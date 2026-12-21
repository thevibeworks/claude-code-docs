---
title: API and data retention
url: https://platform.claude.com/docs/en/manage-claude/api-and-data-retention
description: Learn about how Anthropic's APIs and associated features retain data, including information about zero data retention (ZDR) and HIPAA-ready API access.
---

This page covers the Claude API (`api.anthropic.com`), Claude Platform on AWS, [Claude Models on Google Cloud (Anthropic managed)](https://platform.claude.com/docs/en/build-with-claude/claude-models-on-google-cloud/anthropic-managed), and [Claude in Microsoft Foundry](https://platform.claude.com/docs/en/build-with-claude/claude-in-microsoft-foundry), where Anthropic is the data processor. On Claude Models on Google Cloud (Google managed) and Amazon Bedrock, the cloud provider is the data processor; refer to those platforms’ data retention and compliance documentation for their equivalent controls.

Anthropic now offers three data handling arrangements for the Claude API: [legacy zero data retention (Legacy ZDR)](https://platform.claude.com/docs/en/manage-claude/api-and-data-retention#zero-data-retention-zdr-scope), [HIPAA readiness](https://platform.claude.com/docs/en/manage-claude/api-and-data-retention#hipaa-readiness), and [Enterprise Frontier Safeguards (EFS ZDR)](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/overview). The [feature eligibility table](https://platform.claude.com/docs/en/manage-claude/api-and-data-retention#feature-eligibility) lists which API features each arrangement covers. For Anthropic’s standard retention policies outside these arrangements, see the [commercial data retention policy](https://privacy.claude.com/en/articles/7996866-how-long-do-you-store-my-organization-s-data) and the [consumer data retention policy](https://privacy.claude.com/en/articles/10023548-how-long-do-you-store-my-data).

<Warning>
  EFS ZDR is in beta. While EFS ZDR rolls out, if you see references to “ZDR” in our Documentation outside the Enterprise Frontier Safeguards guide, these references refer to Legacy ZDR.
</Warning>

## How Anthropic approaches data retention

Different APIs and features have different storage needs. Where a feature does not require storage of customer prompts or responses, it might be eligible for ZDR. Where a feature necessarily requires storage, Anthropic designs for the smallest possible retention footprint under the following commitments:

* Retained data is never used for model training without your express permission.
* Only what is technically necessary for the feature to work is retained. Conversation content (your prompts and Claude’s outputs) is not retained by default. The exception is [Covered Models](https://platform.claude.com/docs/en/manage-claude/api-and-data-retention#model-specific-data-retention-requirements), which require 30-day retention unless your organization qualifies to use them with zero data retention.
* Retained data is purged on the shortest practical time to live (TTL), and Anthropic aims to give customers control over how long data is retained. What is held, and the retention duration where a specific TTL applies, is documented on each feature’s page.

Several retention models sit outside the Legacy ZDR and HIPAA arrangements described on this page. Data accessible through the [Compliance API](https://platform.claude.com/docs/en/manage-claude/compliance-api) follows its own retention model:

* **[Activity Feed](https://platform.claude.com/docs/en/manage-claude/compliance-activity-feed):** The feed retains data for 6 years.
* **Chat, file, and project content from claude.ai:** This content follows your organization’s retention policy unless a user deletes it sooner. The policy is set on the [Data and privacy](https://claude.ai/admin-settings/data-privacy-controls) page under **Organization settings** in claude.ai.
* **[Local session transcripts](https://platform.claude.com/docs/en/manage-claude/compliance-sessions#retrieve-local-sessions):** These transcripts come from sessions on users’ machines, in apps such as Cowork and Claude Code. They’re stored for 6 years by default. If your organization sets a finite custom conversation retention period (the same claude.ai setting), they’re stored for that period instead.
* **[Remote session transcripts](https://platform.claude.com/docs/en/manage-claude/compliance-sessions#retrieve-remote-sessions):** Transcripts from Cowork in the cloud and Claude Tag have no default retention period. See [Retention and deletion](https://platform.claude.com/docs/en/manage-claude/compliance-sessions#retention-and-deletion).

The Compliance API does not capture local sessions for which ZDR is in effect. For organizations with HIPAA readiness enabled, it captures Cowork and Claude Code local sessions only and stores their transcripts for 30 days.

## Legacy zero data retention (Legacy ZDR)

Under a Legacy ZDR arrangement, Anthropic does not store customer prompts or responses at rest after the API response is returned, except where needed to comply with law or combat misuse. For what Anthropic still retains under a ZDR agreement, see Anthropic’s [zero data retention article](https://privacy.claude.com/en/articles/8956058-i-have-a-zero-data-retention-agreement-with-anthropic-what-products-does-it-apply-to).

Whom to contact for ZDR depends on your platform:

* **Claude API:** Contact the [Anthropic sales team](https://claude.com/contact-sales).
* **Claude Models on Google Cloud (Anthropic managed) and Claude Platform on AWS:** Contact your Anthropic account representative.
* **Claude in Microsoft Foundry:** See [Legacy ZDR on Claude in Microsoft Foundry](https://platform.claude.com/docs/en/manage-claude/microsoft-foundry-data-handling#legacy-zero-data-retention), which also says where ZDR is enabled.

On the Claude API, Claude Platform on AWS, and Claude Models on Google Cloud (Anthropic managed), ZDR is enabled for each organization. Your Anthropic account team must enable it for each new organization. ZDR does not automatically extend to other organizations under the same account.

Organizations with a ZDR arrangement cannot call the Claude API directly from a browser: the API rejects their cross-origin (CORS) requests. To call the API from a web application, send the requests from your own back end. See [Browser-based applications](https://platform.claude.com/docs/en/manage-claude/authentication#browser-based-applications).

### What Legacy ZDR covers

* **Claude Messages and Token Counting APIs:** Legacy ZDR applies to these endpoints for eligible features listed in the [feature eligibility table](https://platform.claude.com/docs/en/manage-claude/api-and-data-retention#feature-eligibility). Features that use `/v1/messages` but are marked “No” in the table (such as code execution) are not covered.
* **Claude Code with API keys:** Legacy ZDR applies when Claude Code is used with API keys from a Commercial organization (an organization under Anthropic’s Commercial Terms of Service, as distinct from a consumer Claude account). If metrics logging is enabled in Claude Code, productivity data such as usage statistics is exempted from Legacy ZDR and may be retained. Claude Code on Claude Enterprise is not covered by this arrangement and has a separate ZDR offering; see [What Legacy ZDR does not cover](https://platform.claude.com/docs/en/manage-claude/api-and-data-retention#what-zdr-does-not-cover).
* **Claude Platform on AWS:** [Claude Platform on AWS](https://platform.claude.com/docs/en/build-with-claude/claude-platform-on-aws) follows the same data retention policy as the first-party Claude API. ZDR is available on request.
* **Claude Models on Google Cloud (Anthropic managed):** [Claude Models on Google Cloud (Anthropic managed)](https://platform.claude.com/docs/en/build-with-claude/claude-models-on-google-cloud/anthropic-managed) follows the same data retention policy as the first-party Claude API. ZDR is available on request.
* **Claude in Microsoft Foundry:** Legacy ZDR is available on [Claude in Microsoft Foundry](https://platform.claude.com/docs/en/build-with-claude/claude-in-microsoft-foundry) to eligible customers, on request and subject to Anthropic’s approval. For details, see [Legacy ZDR on Claude in Microsoft Foundry](https://platform.claude.com/docs/en/manage-claude/microsoft-foundry-data-handling#legacy-zero-data-retention).

### What Legacy ZDR does not cover

* **Claude Console:** Any usage in the Claude Console, including playground.
* **Claude Managed Agents:** Claude Managed Agents is a stateful resource; session transcripts persist until you delete them. The exception is self-hosted Claude Managed Agents, where you store the transcripts yourself, as [How long data is kept](https://platform.claude.com/docs/en/managed-agents/self-hosted-data-and-access#how-long-data-is-kept) describes.
* **Claude consumer products:** Claude Free, Pro, Max, and Ultra plans, including when customers on those plans use Claude’s web, desktop, or mobile apps or Claude Code.
* **Claude Teams and Claude Enterprise product interfaces:** These interfaces are not ZDR-eligible. The one exception is Claude Code on Claude Enterprise, which has its own ZDR offering, separate from the Legacy ZDR arrangement described on this page. That offering is available only to qualified accounts on Claude Enterprise and requires separate enablement by Anthropic. See the [Claude Code ZDR documentation](https://code.claude.com/docs/en/zero-data-retention), which applies to Claude Enterprise organizations only.
* **Claude for Excel:** Not currently ZDR-eligible.
* **Covered Models:** These models require 30-day data retention unless your organization qualifies to use them with zero data retention. For the models and the Legacy ZDR rule for each, see [Model-specific data retention requirements](https://platform.claude.com/docs/en/manage-claude/api-and-data-retention#model-specific-data-retention-requirements).
* **Third-party integrations:** Data processed by third-party websites, tools, or other integrations is not covered, though some may have similar offerings. Review each service’s data handling practices.
* **Flagged content and legal holds:** See [Retention regardless of arrangement](https://platform.claude.com/docs/en/manage-claude/api-and-data-retention#retention-regardless-of-arrangement).

<Note>
  For the most up-to-date information on which products and features are ZDR-eligible, refer to your contract terms or contact your Anthropic account representative.
</Note>

## HIPAA readiness

The Claude API supports HIPAA-ready integrations for organizations that handle protected health information (PHI). With a signed BAA and a HIPAA-enabled organization, you can use supported API features to process PHI while supporting your organization’s HIPAA compliance. Eligible organizations can review and execute the BAA and enable HIPAA readiness directly from the Claude Console. HIPAA readiness applies a broader set of privacy and security safeguards than ZDR (encryption, access controls, and audit logging that protect PHI throughout its lifecycle) rather than requiring immediate deletion. If your organization handles PHI, HIPAA readiness is the arrangement to use; you do not also need ZDR. See the [feature eligibility table](https://platform.claude.com/docs/en/manage-claude/api-and-data-retention#feature-eligibility) for which features each arrangement covers.

<Note>
  This page covers HIPAA readiness for the Claude API. For the full HIPAA Implementation Guide covering Claude Enterprise and configuration requirements, see the [Anthropic Trust Center](https://trust.anthropic.com/resources).
</Note>

### What HIPAA readiness covers

* **Claude API:** HIPAA readiness applies to the Claude API (`api.anthropic.com`) for eligible features listed in the [feature eligibility table](https://platform.claude.com/docs/en/manage-claude/api-and-data-retention#feature-eligibility).
* **Claude Platform on AWS:** HIPAA readiness applies to the [eligible features](https://platform.claude.com/docs/en/manage-claude/api-and-data-retention#feature-eligibility) that Claude Platform on AWS supports. For requirements and setup, see [HIPAA readiness on Claude Platform on AWS](https://platform.claude.com/docs/en/build-with-claude/claude-platform-on-aws#hipaa-readiness).
* **Claude Models on Google Cloud (Anthropic managed):** HIPAA readiness applies to the [eligible features](https://platform.claude.com/docs/en/manage-claude/api-and-data-retention#feature-eligibility) that Claude Models on Google Cloud (Anthropic managed) supports. For requirements and setup, see [HIPAA readiness on Claude Models on Google Cloud (Anthropic managed)](https://platform.claude.com/docs/en/build-with-claude/claude-models-on-google-cloud/anthropic-managed#hipaa-readiness).
* **Claude in Microsoft Foundry:** [Claude in Microsoft Foundry](https://platform.claude.com/docs/en/build-with-claude/claude-in-microsoft-foundry) is an eligible service under either [hosting option](https://platform.claude.com/docs/en/build-with-claude/claude-in-microsoft-foundry#hosting-options) when you meet the HIPAA readiness requirements for Microsoft Foundry. For those requirements, whom to ask, and where to find the covered features, see [HIPAA readiness on Claude in Microsoft Foundry](https://platform.claude.com/docs/en/manage-claude/microsoft-foundry-data-handling#hipaa-readiness).

### What HIPAA readiness does not cover

* **Claude consumer products:** Claude Free, Pro, Max, and Ultra plans.

* **Claude Console:** Usage through the Claude Console interface (enabling HIPAA readiness from Console settings is supported; processing PHI through the Console is not covered).

* **Partner-operated platforms:** Claude Models on Google Cloud (Google managed) and Amazon Bedrock. Refer to those platforms’ compliance documentation.

* **Third-party integrations:** Data processed by external tools or services connected to your application.

* **Claude Code:** Claude Code is not covered under HIPAA readiness.

* **[Enterprise Frontier Safeguards](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/overview) (EFS):**

  EFS is not a [HIPAA-eligible service](https://platform.claude.com/docs/en/manage-claude/api-and-data-retention#hipaa-readiness) and is not covered under your Business Associate Agreement (BAA). Do not send protected health information (PHI) to a workspace that uses EFS.

* **Beta features:** Features in beta are generally not covered under the BAA unless explicitly listed as eligible in the [feature eligibility table](https://platform.claude.com/docs/en/manage-claude/api-and-data-retention#feature-eligibility).

* **Flagged content and legal holds:** See [Retention regardless of arrangement](https://platform.claude.com/docs/en/manage-claude/api-and-data-retention#retention-regardless-of-arrangement).

### PHI handling guidelines

Protected health information (PHI) includes any individually identifiable health information. In the context of the Claude API, PHI typically appears in message content (prompts and Claude’s responses), attached files (images, PDFs), and file names or metadata associated with message content. The following fields are not expected to contain PHI under the BAA: workspace names, user information (name, email, phone number), billing data, and support tickets.

When using [structured outputs](https://platform.claude.com/docs/en/build-with-claude/structured-outputs) or tools with `strict: true`, the API compiles JSON schemas into grammars that are cached separately from message content. These cached schemas do not receive the same PHI protections as prompts and responses. **Do not include PHI in JSON schema definitions.** This restriction applies to schema property names, `enum` values, `const` values, and `pattern` regular expressions. Patient-specific information should appear only in message content, where it is protected under HIPAA safeguards.

### HIPAA error handling

Your signed BAA is the official source of truth for which features are covered. The API also enforces these restrictions automatically. When a HIPAA-enabled organization sends a request that includes a non-eligible feature, the API returns a `400` error to prevent accidental use of features not covered by your BAA:

```json
{
  "type": "error",
  "error": {
    "type": "invalid_request_error",
    "message": "The requested features are not available for HIPAA-regulated organizations without Zero Data Retention: code_execution."
  }
}
```

The error message lists the non-eligible features detected in the request; remove them and retry. The phrase “without Zero Data Retention” is the API’s own wording and does not change the resolution. Client-side tools whose Details column in the [feature eligibility table](https://platform.claude.com/docs/en/manage-claude/api-and-data-retention#feature-eligibility) says they are not blocked are accepted but remain outside HIPAA readiness.

### Getting started with HIPAA readiness

There are two ways to set up HIPAA-ready API access. Eligible organizations can enable it directly in the Claude Console with Anthropic’s standard BAA; organizations that require a negotiated BAA should work with their account team.

An organization can’t turn on HIPAA readiness either way if Anthropic has a [record that it doesn’t process PHI](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/setup-console#phi). Anthropic adds the record when your company makes that confirmation to get EFS for the organization.

#### Enable in the Console (standard BAA)

The self-serve HIPAA configuration isn’t available to an organization with a ZDR arrangement. For how the BAA applies to an organization with ZDR, see the [HIPAA Implementation Guide](https://trust.anthropic.com/resources).

For more requirements on cloud platforms, see [HIPAA readiness on Claude Models on Google Cloud (Anthropic managed)](https://platform.claude.com/docs/en/build-with-claude/claude-models-on-google-cloud/anthropic-managed#hipaa-readiness) or [HIPAA readiness on Claude Platform on AWS](https://platform.claude.com/docs/en/build-with-claude/claude-platform-on-aws#hipaa-readiness).

<Steps>
  <Step title="Open your organization’s HIPAA settings">
    In the Claude Console, go to the [Data privacy](https://platform.claude.com/data-controls/privacy) page (`platform.claude.com/data-controls/privacy`). Organization admins with the HIPAA management permission see a **HIPAA compliance** card there. If the address opens a different page, the card is on that page. If that page has a dropdown menu at the top and you don’t see the card, select **Organization** from it. If your organization is eligible but you can’t open the page or find the option, ask an organization admin to complete these steps.
  </Step>

  <Step title="Review and execute the BAA">
    <Warning>
      After you enable HIPAA readiness for your organization, the configuration is permanent. An administrator can’t disable it.
    </Warning>

    Download the Business Associate Agreement and the HIPAA Implementation Guide, then accept the agreement as an authorized legal representative of your organization. Each step becomes available after you download the prior document, and your enablement is bound to the exact BAA version you downloaded.
  </Step>

  <Step title="Wait for HIPAA readiness to apply">
    HIPAA readiness controls can take up to an hour to apply after you accept the agreement. The API automatically enforces feature restrictions, returning an error for requests that use non-eligible features. See [HIPAA error handling](https://platform.claude.com/docs/en/manage-claude/api-and-data-retention#hipaa-error-handling) for the error and the client-side tool exception.
  </Step>
</Steps>

#### Get help enabling in the Console

If you’re an organization admin, what to do depends on the **HIPAA compliance** card:

* If the **Enable** button is disabled, contact [Anthropic support](https://support.claude.com) or your account team.
* If your company confirmed that the organization doesn’t process PHI, the Claude Console hides the card. Use a separate organization for workloads that process PHI.
* If you can’t see the card for another reason, contact the [Anthropic sales team](https://claude.com/contact-sales). Anthropic executes the BAA and enables HIPAA readiness for your organization.

#### Contact sales (custom BAA)

If your organization requires a negotiated or custom BAA, contact the [Anthropic sales team](https://claude.com/contact-sales). Anthropic executes the BAA and enables HIPAA readiness for your organization.

#### Build with eligible features

Whichever path you use, confirm which features are supported in the [feature eligibility table](https://platform.claude.com/docs/en/manage-claude/api-and-data-retention#feature-eligibility) and review the [PHI handling guidelines](https://platform.claude.com/docs/en/manage-claude/api-and-data-retention#phi-handling-guidelines) for features that restrict where PHI can appear. For detailed configuration and compliance requirements, refer to the [HIPAA Implementation Guide](https://trust.anthropic.com/resources).

<Warning>
  HIPAA readiness is enforced at the organization level. If you need both HIPAA-ready and general-purpose API access, use separate organizations for each.
</Warning>

## Model-specific data retention requirements

Covered Models require 30-day data retention unless your organization qualifies to use them with zero data retention. See the [Covered Models support article](https://support.claude.com/en/articles/15425695). The following models are designated Covered Models:

* Claude Fable 5.2, Claude Fable 5.1, and Claude Fable 5
* Claude Mythos 5.2, Claude Mythos 5.1, and Claude Mythos 5
* Claude Opus 5.6

You can use a Covered Model in the following ways:

* **With 30-day retention:** If your organization has a Legacy ZDR arrangement, [enable retention for a workspace](https://platform.claude.com/docs/en/manage-claude/api-and-data-retention#enable-30-day-retention-for-a-workspace).

* **Under EFS ZDR:** Set up [Enterprise Frontier Safeguards](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/overview) if your organization qualifies for it. Don’t send protected health information (PHI) to a workspace that uses EFS.

* **Under Legacy ZDR:** The rule depends on the model:

  * The listed Claude Fable and Claude Mythos models are not available unless expressly authorized by Anthropic.
  * For Claude Opus 5.6, [check whether your organization is eligible](https://platform.claude.com/docs/en/manage-claude/api-and-data-retention#legacy-zdr-eligibility).

A Claude API organization with standard data retention already meets the 30-day requirement.

On the Claude API, if your data retention configuration doesn’t meet a Covered Model’s requirement, requests to that model return a 400 `invalid_request_error`:

```json
{
  "type": "error",
  "error": {
    "type": "invalid_request_error",
    "message": "In order to access this model, your organization or workspace must have data retention enabled."
  }
}
```

For Claude Mythos models, the error is a 404 `not_found_error` instead. A 404 can also mean that you don’t have access to the model, so ask your account team to confirm your access before you turn on retention.

The 30-day data retention requirement applies wherever Covered Models are offered. On the Claude API (including Claude Platform on AWS), Anthropic handles retained data. On Amazon Bedrock and Google Cloud’s Agent Platform, retained data stays within your cloud provider’s environment; review each platform’s documentation for enablement steps.

An organization that already has Legacy ZDR can [apply for a data retention exemption](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/apply) to use supported Covered Models under it for internal use. The application covers the Claude API, Claude Platform on AWS, and Claude Models on Google Cloud (Anthropic managed).

### Enable 30-day retention for a workspace

Organizations with a Legacy ZDR arrangement can use [Covered Models](https://platform.claude.com/docs/en/manage-claude/api-and-data-retention#model-specific-data-retention-requirements) in a workspace by enabling 30-day retention for that workspace. The setting covers the workspace’s requests to every model, not only to Covered Models. Other workspaces in the organization keep Legacy ZDR.

In some organizations, such as those approved for Enterprise Frontier Safeguards, the **Standard data retention** option in these steps is named **Anthropic managed**.

<Steps>
  <Step title="Open the workspace’s data retention settings">
    In the Claude Console, go to the [Data retention](https://platform.claude.com/data-controls/retention) page (`platform.claude.com/data-controls/retention`) and select the workspace from the dropdown menu at the top of the page.

    In the default workspace, 30-day retention can also cover [requests from people who didn’t choose a workspace](https://platform.claude.com/docs/en/manage-claude/api-and-data-retention#retention-in-the-default-workspace).
  </Step>

  <Step title="Turn on 30-day data retention">
    <Warning>
      If your [Business Associate Agreement (BAA)](https://support.claude.com/en/articles/15455031) covers protected health information (PHI) only when you use ZDR, don’t send PHI through a workspace with 30-day retention.
    </Warning>

    Select **Standard data retention** (30-day retention) and click **Save**. A confirmation dialog box then asks you to review and accept the terms that apply to data retention for the workspace. Data retention turns on for the workspace only after you accept them.

    To use PHI with a model that requires 30-day retention, contact [Anthropic support](https://support.claude.com) or your account team about a separate [HIPAA-ready organization](https://platform.claude.com/docs/en/manage-claude/api-and-data-retention#hipaa-readiness). Don’t send PHI until they confirm it’s ready.
  </Step>

  <Step title="Verify">
    Reload the page and confirm that the workspace has **Standard data retention** selected. Requests to Covered Models from this workspace then succeed.
  </Step>
</Steps>

#### Retention in the default workspace

Some apps allow people to sign in with a Claude Console account without choosing a workspace. Their requests then fall back to the [default workspace](https://platform.claude.com/docs/en/manage-claude/workspaces#how-workspaces-work). If you enable 30-day retention there, it covers those requests too. To avoid retaining those requests, enable 30-day retention for a different workspace instead.

If the Claude Console says that the default workspace’s retention is managed at the organization level, use a different workspace.

### Use Claude Opus 5.6 under Legacy ZDR

Not every organization with a Legacy ZDR arrangement is eligible to use Claude Opus 5.6 under it. This section doesn’t apply to [requests that use EFS](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/overview).

Follow the first case that describes you:

* **You run a platform that offers Claude to your own customers:** Ask your account team to confirm your eligibility. You must also accept the Platform Zero Data Retention terms, unless terms that you signed earlier cover the model. See [Check which end customers are eligible](https://platform.claude.com/docs/en/manage-claude/user-profiles/check-eligibility). If your account team confirms that you have only [non-promptable offerings](https://platform.claude.com/docs/en/manage-claude/user-profiles/promptable-offerings), you don’t need the Platform Zero Data Retention terms for those offerings.
* **You use Claude through a cloud provider:** Ask your account team whether you can use the model there with zero data retention. Unless Anthropic has confirmed you’re eligible, use the model with 30-day retention. On Amazon Bedrock, [AWS can also confirm your eligibility](https://platform.claude.com/docs/en/build-with-claude/claude-on-amazon-bedrock-legacy#data-retention). If your Anthropic account team confirms you’re eligible, you don’t need to sign additional terms with Anthropic for your own internal use or for [non-promptable offerings](https://platform.claude.com/docs/en/manage-claude/user-profiles/promptable-offerings). For promptable offerings, you must first accept the Platform Zero Data Retention terms, unless terms you already signed cover the model.
* **You have an Anthropic account team:** Ask them to confirm your eligibility. You can use the model under Legacy ZDR for your own internal use and for [non-promptable offerings](https://platform.claude.com/docs/en/manage-claude/user-profiles/promptable-offerings) once they confirm you’re eligible. You don’t need to sign additional terms for these uses. For promptable offerings, you must first accept the Platform Zero Data Retention terms, unless terms you already signed cover the model.
* **You have no account team:** Unless you already qualify for Enterprise Frontier Safeguards, [apply in the Verification Portal](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/apply). Not every applicant is approved. If you need to apply, your existing arrangement covers the model only after Anthropic approves your application.

Your eligibility might not extend to requests that you make under the Cyber Verification Program. See the [program’s rules for Legacy ZDR](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/cyber-verification-program#legacy-zdr).

## Feature eligibility

The following tables list which Claude API features are eligible for Legacy ZDR, [Enterprise Frontier Safeguards ZDR (EFS ZDR)](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/overview), and HIPAA readiness arrangements. They split the features as the [Features overview](https://platform.claude.com/docs/en/build-with-claude/overview) does.

Each eligibility column uses three values:

* **Yes:** The feature is fully eligible under the arrangement. For Legacy ZDR, “Yes” applies to a [Covered Model](https://platform.claude.com/docs/en/manage-claude/api-and-data-retention#model-specific-data-retention-requirements) only if your organization qualifies to use that model under Legacy ZDR.

* **Yes (qualified):** Your prompts and Claude’s outputs are not stored, but a bounded technical artifact (named in the Details column) is retained briefly for the feature to function. See [How Anthropic approaches data retention](https://platform.claude.com/docs/en/manage-claude/api-and-data-retention#how-anthropic-approaches-data-retention) for the commitments that govern these features.

* **No:** The feature is not eligible. These rules apply unless the Details column says otherwise:

  * Under HIPAA readiness, the API blocks requests that include the feature and returns a `400` error.
  * Under Legacy ZDR and EFS ZDR, don’t rely on the API to block the feature. Any data that the feature handles falls outside your arrangement and follows the feature’s documented retention policy.

For EFS ZDR, the tables cover `api.anthropic.com` only. Under EFS ZDR, “not stored” means not stored by Anthropic: [Sealed Safety Data](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/customer-owned-storage#what-is-stored) goes to your own storage. EFS ZDR applies once your setup takes effect. See [How long changes take](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/faq#how-long-changes-take).

ZDR eligibility is not the same as coverage under your BAA. For example, the web fetch tool is marked “Yes” for ZDR and “No” for HIPAA, and the [HIPAA Implementation Guide](https://trust.anthropic.com/resources) marks it as not covered. A ZDR arrangement doesn’t block such a feature, so a request that succeeds isn’t proof of coverage. Before you send PHI through a feature, check the guide, not only these tables, for what your BAA covers.

### Platform features

This section lists features that relate to both the [Messages API](https://platform.claude.com/docs/en/build-with-claude/working-with-messages) and [Claude Managed Agents](https://platform.claude.com/docs/en/managed-agents/overview). Some are available in only one of them. This table gives each feature’s eligibility in the Messages API. In Claude Managed Agents, no feature is eligible for Legacy ZDR or HIPAA readiness, except for self-hosted Managed Agents under Legacy ZDR. See the Claude Managed Agents row under [Managed Agents features](https://platform.claude.com/docs/en/manage-claude/api-and-data-retention#managed-agents-features).

| Feature | Endpoint | ZDR eligible (Legacy and EFS) | HIPAA eligible | Details |
| :---- | :---- | :---- | :---- | :---- |
| [Advisor tool](https://platform.claude.com/docs/en/agents-and-tools/tool-use/advisor-tool) | `/v1/messages` with `advisor` tool | Yes | No | Advisor model output is returned in the API response; nothing is stored server-side after the response. |
| [Agent Skills](https://platform.claude.com/docs/en/agents-and-tools/agent-skills/overview) | `/v1/skills`, `/v1/messages` with `skills` | No | No | Skill data retained according to standard policy. [Learn more](https://platform.claude.com/docs/en/agents-and-tools/agent-skills/overview#data-retention) |
| [Batch processing](https://platform.claude.com/docs/en/build-with-claude/batch-processing) | `/v1/messages/batches` | No | No | 29-day retention; async storage required. [Learn more](https://platform.claude.com/docs/en/build-with-claude/batch-processing#data-retention) Under EFS ZDR or with Anthropic Human Review off, the Batch API refuses new batches. [Learn more](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/human-review-and-access-transparency#turn-off-anthropic-human-review) |
| [Browser use tool](https://platform.claude.com/docs/en/agents-and-tools/tool-use/browser-use-tool) | `/v1/messages` with `browser` toolset | Yes | No | Client-side tool. Anthropic does not run browser actions or retain page content beyond standard API handling. [Learn more](https://platform.claude.com/docs/en/agents-and-tools/tool-use/browser-use-tool#data-retention) Not covered under HIPAA readiness; requests that include the browser use tool are not blocked. |
| [Citations](https://platform.claude.com/docs/en/build-with-claude/citations) | `/v1/messages` | Yes | Yes |  |
| [Computer use tool](https://platform.claude.com/docs/en/agents-and-tools/tool-use/computer-use-tool) | `/v1/messages` with `computer` toolset or tool | Yes | Yes | Client-side tool where screenshots and files are captured and stored in your environment, not by Anthropic. [Learn more](https://platform.claude.com/docs/en/agents-and-tools/tool-use/computer-use-tool#data-retention) |
| [Data residency](https://platform.claude.com/docs/en/manage-claude/data-residency) | `/v1/messages` with `inference_geo` | Yes | Yes |  |
| [Effort](https://platform.claude.com/docs/en/build-with-claude/effort) | `/v1/messages` with `effort` | Yes | Yes |  |
| [Fast mode](https://platform.claude.com/docs/en/build-with-claude/fast-mode) | `/v1/messages` with `speed: "fast"` | Yes | Yes | Same Messages API endpoint with faster inference. ZDR applies regardless of speed setting. |
| [Files API](https://platform.claude.com/docs/en/build-with-claude/files) | `/v1/files` | No | No | Files retained until explicitly deleted or they reach their configured expiration. [Learn more](https://platform.claude.com/docs/en/build-with-claude/files#data-retention) |
| [MCP connector](https://platform.claude.com/docs/en/agents-and-tools/mcp-connector) | `/v1/messages` with `mcp_servers` | No | No | Data retained according to standard policy. [Learn more](https://platform.claude.com/docs/en/agents-and-tools/mcp-connector#data-retention) |
| [MCP tunnels](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-platform/overview) | `/v1/tunnels` | No | No | Research preview. The Security model section of the MCP tunnels on Claude Platform page describes the data-flow boundary and subprocessor details. |
| [Mid-conversation system messages](https://platform.claude.com/docs/en/build-with-claude/mid-conversation-system-messages) | `/v1/messages` with `role: "system"` messages | Yes | Yes | Request-shape capability of the Messages API; mid-conversation system messages flow through the standard inference path and nothing is stored server-side after the response. |
| [PDF support](https://platform.claude.com/docs/en/build-with-claude/pdf-support) | `/v1/messages` | Yes | Yes | HIPAA eligibility applies to PDFs sent inline through the Messages API, not through the Files API. |
| [Programmatic tool calling](https://platform.claude.com/docs/en/agents-and-tools/tool-use/programmatic-tool-calling) | `/v1/messages` with `code_execution` tool | No | No | Built on code execution containers; data retained up to 30 days. [Learn more](https://platform.claude.com/docs/en/agents-and-tools/tool-use/programmatic-tool-calling#data-retention) |
| [Prompt caching](https://platform.claude.com/docs/en/build-with-claude/prompt-caching) | `/v1/messages` | Yes | Yes | Your prompts and Claude’s outputs are not stored. KV cache representations and cryptographic hashes are held in memory for the cache TTL and promptly deleted after expiry. [Learn more](https://platform.claude.com/docs/en/build-with-claude/prompt-caching#data-retention) |
| ↳ [Cache diagnostics](https://platform.claude.com/docs/en/build-with-claude/cache-diagnostics) | `/v1/messages` with `diagnostics` | Yes (qualified) | No | Your prompts and Claude’s outputs are not stored. A fingerprint of cryptographic hashes and token-count estimates is retained briefly to allow comparison against the next request. [Learn more](https://platform.claude.com/docs/en/build-with-claude/cache-diagnostics#data-retention) |
| [Search results](https://platform.claude.com/docs/en/build-with-claude/search-results) | `/v1/messages` with `search_results` source | Yes | Yes |  |
| [Structured outputs](https://platform.claude.com/docs/en/build-with-claude/structured-outputs) | `/v1/messages` | Yes (qualified) | Yes | Your prompts and Claude’s outputs are not stored. Only the JSON schema is cached, for up to 24 hours since last use. This also covers strict tool use (`strict: true` on tools), which uses the same grammar pipeline. [Learn more](https://platform.claude.com/docs/en/build-with-claude/structured-outputs#data-retention) Under EFS ZDR, a customer-managed key turns off structured outputs with Claude Fable and Claude Mythos models. [Learn more](https://platform.claude.com/docs/en/manage-claude/cmek-coverage-claude-platform#turned-off-or-changed) PHI must not be included in JSON schema definitions; see PHI handling guidelines. [Learn more](https://platform.claude.com/docs/en/manage-claude/api-and-data-retention#phi-handling-guidelines) |
| [Thinking](https://platform.claude.com/docs/en/build-with-claude/thinking) | `/v1/messages` with `thinking` | Yes | Yes | Thinking titles aren’t HIPAA eligible. A request from a HIPAA-enabled organization that sends the `thinking-display-titles-2026-12-01` beta header returns a 400 error. |
| ↳ [Adaptive thinking](https://platform.claude.com/docs/en/build-with-claude/thinking/adaptive) | `/v1/messages` | Yes | Yes |  |
| ↳ [Thinking titles](https://platform.claude.com/docs/en/build-with-claude/thinking/titles) | `/v1/messages` with `display: "titles"` | Yes | No | A request from a HIPAA-enabled organization that sends the beta header returns a 400 error. |
| [Threshold compaction](https://platform.claude.com/docs/en/build-with-claude/compaction-threshold) | `/v1/messages` with `context_management` | Yes | No | Server-side compaction results are returned and round-tripped statelessly through the API response. |
| [Token counting](https://platform.claude.com/docs/en/build-with-claude/token-counting) | `/v1/messages/count_tokens` | Yes | Yes | Count tokens before sending requests. |
| [Tool search tool](https://platform.claude.com/docs/en/agents-and-tools/tool-use/tool-search-tool) | `/v1/messages` with `tool_search` tool | Yes | No | Server-side tool run by Anthropic; the tool definitions in the request are searched in memory per call and nothing is stored after the response. |
| [Web fetch tool](https://platform.claude.com/docs/en/agents-and-tools/tool-use/web-fetch-tool) | `/v1/messages` with `web_fetch` tool | Yes | No | `web_fetch_20260209` and later versions are not eligible for Legacy ZDR or EFS ZDR by default because they use dynamic filtering. To turn off dynamic filtering, set `"allowed_callers": ["direct"]` on the tool. Fetched web content returned in the API response. Website publishers might retain request data (such as fetched URLs and request metadata) according to their own policies. [Learn more](https://platform.claude.com/docs/en/agents-and-tools/tool-use/server-tools#zdr-and-allowed-callers) |
| ↳ [Dynamic filtering](https://platform.claude.com/docs/en/agents-and-tools/tool-use/web-fetch-tool#dynamic-filtering) | `/v1/messages` with `web_fetch_20260209` or later | No | No | Relies on code execution. [Learn more](https://platform.claude.com/docs/en/agents-and-tools/tool-use/code-execution-tool#data-retention) |
| [Web search tool](https://platform.claude.com/docs/en/agents-and-tools/tool-use/web-search-tool) | `/v1/messages` with `web_search` tool | Yes | Yes | `web_search_20260209` and later versions are not eligible for Legacy ZDR, EFS ZDR, or HIPAA readiness by default because they use dynamic filtering. To turn off dynamic filtering, set `"allowed_callers": ["direct"]` on the tool. Real-time web search results returned in the API response. [Learn more](https://platform.claude.com/docs/en/agents-and-tools/tool-use/server-tools#zdr-and-allowed-callers) |
| ↳ [Dynamic filtering](https://platform.claude.com/docs/en/agents-and-tools/tool-use/web-search-tool#dynamic-filtering) | `/v1/messages` with `web_search_20260209` or later | No | No | Relies on code execution. [Learn more](https://platform.claude.com/docs/en/agents-and-tools/tool-use/code-execution-tool#data-retention) |

### Messages API features

| Feature | Endpoint | ZDR eligible (Legacy and EFS) | HIPAA eligible | Details |
| :---- | :---- | :---- | :---- | :---- |
| [Async tools](https://platform.claude.com/docs/en/agents-and-tools/tool-use/async-tools) | `/v1/messages` with the wait tool or `status: "running"` tool results | Yes | No | Without a message thread, async tools add no storage of their own. On a message thread, which isn’t ZDR eligible, the thread’s own retention applies to the whole conversation, running calls included. |
| [Bash tool](https://platform.claude.com/docs/en/agents-and-tools/tool-use/bash-tool) | `/v1/messages` with `bash` tool | Yes | Yes | Client-side tool run in your environment. |
| [Code execution tool](https://platform.claude.com/docs/en/agents-and-tools/tool-use/code-execution-tool) | `/v1/messages` with `code_execution` tool | No | No | Container data retained up to 30 days. [Learn more](https://platform.claude.com/docs/en/agents-and-tools/tool-use/code-execution-tool#data-retention) |
| [Context editing](https://platform.claude.com/docs/en/build-with-claude/context-editing) | `/v1/messages` with `context_management` | Yes | No | Context edits (tool use clearing and thinking clearing) are applied in real time. |
| [Fine-grained tool streaming](https://platform.claude.com/docs/en/agents-and-tools/tool-use/fine-grained-tool-streaming) | `/v1/messages` | Yes | Yes |  |
| [Memory tool](https://platform.claude.com/docs/en/agents-and-tools/tool-use/memory-tool) | `/v1/messages` with `memory` tool | Yes | Yes | Client-side memory storage where you control data retention. |
| [Message threads](https://platform.claude.com/docs/en/build-with-claude/message-threads) | `/v1/messages` with `thread` | No | No | A thread’s contents (the conversation, system prompt, and tools) are held in memory, encrypted under a server-managed key, never written to durable storage, and deleted no more than 1 hour after the thread’s last use. Using this feature does not affect your use of other ZDR eligible features. [Learn more](https://platform.claude.com/docs/en/build-with-claude/message-threads#data-retention) Under Legacy ZDR and EFS ZDR, the API blocks some requests that include `thread` and returns a `400` `thread_unsupported_request` error. Send the full conversation without `thread` instead. |
| [Messages API](https://platform.claude.com/docs/en/build-with-claude/working-with-messages) | `/v1/messages` | Yes | Yes | Standard API calls for generating Claude responses. |
| [Text editor tool](https://platform.claude.com/docs/en/agents-and-tools/tool-use/text-editor-tool) | `/v1/messages` with `text_editor` tool | Yes | Yes | Client-side tool run in your environment. |

### Managed Agents features

| Feature | Endpoint | ZDR eligible (Legacy and EFS) | HIPAA eligible | Details |
| :---- | :---- | :---- | :---- | :---- |
| [Claude Managed Agents](https://platform.claude.com/docs/en/managed-agents/overview) | `/v1/agents`, `/v1/sessions`, `/v1/environments` | No | No | Not eligible for ZDR, except for self-hosted Managed Agents under Legacy ZDR. Sessions are stateful resources; transcripts persist until you delete them. [Learn more](https://platform.claude.com/docs/en/managed-agents/self-hosted-data-and-access#how-long-data-is-kept) Under EFS ZDR or with Anthropic Human Review off, Anthropic’s Claude Managed Agents service doesn’t run sessions. [Learn more](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/human-review-and-access-transparency#turn-off-anthropic-human-review) Not eligible for HIPAA. Applies to all Managed Agents sub-features. |

### Other features

| Feature | Endpoint | ZDR eligible (Legacy and EFS) | HIPAA eligible | Details |
| ----- | ----- | ----- | ----- | ----- |
| [1M token context window](https://platform.claude.com/docs/en/build-with-claude/context-windows) | `/v1/messages` | Yes | Yes |  |
| [OpenTelemetry export](https://platform.claude.com/docs/en/manage-claude/opentelemetry) | `/v1/messages` | Yes | No | Spans have the same ZDR eligibility as the feature that produces them. HIPAA organizations can export metadata. SDK spans go directly from your environment to your exporter. After delivery, the data is held by the service that you chose, outside Anthropic, under that service’s retention and access controls. |
| [User profiles](https://platform.claude.com/docs/en/manage-claude/user-profiles) | `/v1/user_profiles` | No | No | Profiles are metadata about your end customers and don’t contain prompts or outputs. The profile data you send is retained according to standard policy until you delete the profile. HIPAA-enabled organizations can use user profiles, but the user profiles API is not a HIPAA-eligible service and PHI must not be included in the profile data you send. See [What a profile contains and how Anthropic uses it](https://platform.claude.com/docs/en/manage-claude/user-profiles#what-a-profile-contains-and-how-anthropic-uses-it). |

## Retention regardless of arrangement

Even with ZDR or HIPAA arrangements in place, Anthropic may retain data where required by law or where it has been flagged by Anthropic’s automated trust and safety systems. As a result, if a chat or session is flagged, Anthropic may retain inputs and outputs for up to 2 years.

## Frequently asked questions

<AccordionGroup>
  <Accordion title="How do I know if my organization has Legacy ZDR arrangements?">
    Check your contract terms or contact your Anthropic account representative to confirm whether your organization has Legacy ZDR arrangements in place.
  </Accordion>

  <Accordion title="Can I use ZDR-eligible (qualified) features under my Legacy ZDR arrangement?">
    Yes. These features retain a minimal, documented set of technical data, not your prompts or Claude’s outputs. See the [feature eligibility table](https://platform.claude.com/docs/en/manage-claude/api-and-data-retention#feature-eligibility) legend for what “Yes (qualified)” means and [How Anthropic approaches data retention](https://platform.claude.com/docs/en/manage-claude/api-and-data-retention#how-anthropic-approaches-data-retention) for the commitments that govern these features.
  </Accordion>

  <Accordion title="What happens if I use a feature marked &#x22;No&#x22; under Legacy ZDR?">
    Nothing blocks the request unless the [feature eligibility table](https://platform.claude.com/docs/en/manage-claude/api-and-data-retention#feature-eligibility) says otherwise. Features marked “No” for Legacy ZDR are fundamentally stateful: the Batch API stores your jobs, the Files API stores your files, and code execution runs in persistent containers. Data for these features is retained according to the feature’s documented policy. Using them is a choice to step outside your Legacy ZDR arrangement for that specific data.
  </Accordion>

  <Accordion title="Can I request deletion of data from features that are not ZDR-eligible?">
    Contact your Anthropic account representative to discuss deletion options for non-ZDR features.
  </Accordion>

  <Accordion title="How does HIPAA readiness differ from ZDR?">
    ZDR prevents customer prompts and responses from being stored at rest after the API response is returned, except where needed to comply with law or combat misuse. Under [HIPAA readiness](https://platform.claude.com/docs/en/manage-claude/api-and-data-retention#hipaa-readiness), data can be retained with safeguards that protect PHI. The two arrangements cover different feature sets. See the [feature eligibility table](https://platform.claude.com/docs/en/manage-claude/api-and-data-retention#feature-eligibility).
  </Accordion>

  <Accordion title="Do I still need ZDR if I have HIPAA readiness?">
    No. HIPAA-ready API access is designed as an alternative to ZDR for organizations handling PHI. With HIPAA readiness enabled, you get access to supported API features while maintaining the privacy and security protections that HIPAA requires.
  </Accordion>

  <Accordion title="What happens if I use a non-eligible feature under HIPAA?">
    The API returns a `400` error with an `invalid_request_error` type, except for the client-side tools whose Details column in the [feature eligibility table](https://platform.claude.com/docs/en/manage-claude/api-and-data-retention#feature-eligibility) says they are not blocked (those are accepted but remain outside HIPAA readiness). The error message identifies which features are not available. Remove those features from your request and retry. See [HIPAA error handling](https://platform.claude.com/docs/en/manage-claude/api-and-data-retention#hipaa-error-handling).
  </Accordion>

  <Accordion title="Can I use the same organization for HIPAA and non-HIPAA workloads?">
    No. HIPAA readiness is enforced at the organization level and automatically blocks non-eligible features (client-side tools noted in the table’s Details column are the exception: they are not blocked, but they are still outside HIPAA readiness). Use a separate organization for workloads that do not require HIPAA readiness.
  </Accordion>

  <Accordion title="How do I request HIPAA-ready API access?">
    Eligible organizations can enable HIPAA readiness directly in the Claude Console: an organization admin reviews and executes Anthropic’s standard BAA on the [Data privacy](https://platform.claude.com/data-controls/privacy) page (`platform.claude.com/data-controls/privacy`). If you can’t open that page or find the option, ask an organization admin to enable HIPAA readiness for you. For the steps, see [Getting started with HIPAA readiness](https://platform.claude.com/docs/en/manage-claude/api-and-data-retention#getting-started-with-hipaa-readiness). If your organization requires a negotiated BAA, contact the [Anthropic sales team](https://claude.com/contact-sales). If an organization admin can’t enable HIPAA readiness in the Console, see [Get help enabling in the Console](https://platform.claude.com/docs/en/manage-claude/api-and-data-retention#get-help-enabling-in-the-console).
  </Accordion>

  <Accordion title="Does this apply to Amazon Bedrock or Google Cloud?">
    It depends on who the data processor is:

    * **[Claude Models on Google Cloud (Anthropic managed)](https://platform.claude.com/docs/en/build-with-claude/claude-models-on-google-cloud/anthropic-managed):** Anthropic is the data processor, and the data retention policy is the same as for the first-party Claude API. ZDR is available on request. HIPAA readiness is also available. For its requirements, see [HIPAA readiness on Claude Models on Google Cloud (Anthropic managed)](https://platform.claude.com/docs/en/build-with-claude/claude-models-on-google-cloud/anthropic-managed#hipaa-readiness).
    * **Claude Models on Google Cloud (Google managed) and Amazon Bedrock:** The cloud provider is the data processor. Refer to those platforms’ data retention and compliance policies for their equivalent controls.
  </Accordion>

  <Accordion title="Is Claude Platform on AWS eligible for ZDR or HIPAA readiness?">
    Claude Platform on AWS follows the same data retention policy as the first-party Claude API. ZDR is available on request; contact your Anthropic account representative to enable it. HIPAA readiness is also available. For its requirements, see [HIPAA readiness on Claude Platform on AWS](https://platform.claude.com/docs/en/build-with-claude/claude-platform-on-aws#hipaa-readiness).
  </Accordion>

  <Accordion title="Is Claude Code eligible for ZDR?">
    Claude Code is eligible for ZDR under two separate offerings:

    * **API keys:** Claude Code used with pay-as-you-go API keys from a Commercial organization is covered when that organization has a Legacy ZDR arrangement for the Claude API, which this page describes.
    * **Claude Enterprise:** Claude Code used through Claude Enterprise is covered by a separate offering, ZDR for Claude Code on Claude Enterprise, when Anthropic has enabled it for the organization.

    ZDR is enabled on a per-organization basis. Each new organization requires ZDR to be enabled separately by your account team. ZDR does not automatically apply to new organizations created under the same account.

    Additionally, if you have metrics logging enabled in Claude Code, productivity data (such as usage statistics) is exempted from ZDR and may be retained.

    For full details on ZDR for Claude Code on Claude Enterprise, including disabled features and how to request enablement, see the [Claude Code ZDR documentation](https://code.claude.com/docs/en/zero-data-retention). That documentation applies to Claude Enterprise organizations only and does not describe the Legacy ZDR arrangement for the Claude API.
  </Accordion>

  <Accordion title="Does Claude for Excel support ZDR?">
    No, Claude for Excel is not currently ZDR-eligible.
  </Accordion>

  <Accordion title="How do I request ZDR?">
    On the Claude API, contact the [Anthropic sales team](https://claude.com/contact-sales). For other platforms, see [Legacy zero data retention (Legacy ZDR)](https://platform.claude.com/docs/en/manage-claude/api-and-data-retention#zero-data-retention-zdr-scope).
  </Accordion>
</AccordionGroup>

## Related resources

* [Privacy Policy](https://www.anthropic.com/legal/privacy)
* [Enterprise Frontier Safeguards](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/overview)
* [Structured outputs](https://platform.claude.com/docs/en/build-with-claude/structured-outputs)
* [Prompt caching](https://platform.claude.com/docs/en/build-with-claude/prompt-caching)
* [Batch processing](https://platform.claude.com/docs/en/build-with-claude/batch-processing)
* [Files API reference](https://platform.claude.com/docs/en/api/files/upload)
* [Trust Center](https://trust.anthropic.com/resources)
