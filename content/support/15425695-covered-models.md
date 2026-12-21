# Covered Models

Anthropic may designate certain models as “Covered Models” when they cross capability thresholds that warrant additional safeguards or other treatment. This page lists the models currently designated as Covered Models and describes the data handling, privacy, and access policies that apply to them.

**Note:** These policies apply only to the models listed on this page. All other Claude models continue to operate under your existing agreement and configured retention settings.

## What is a Covered Model?

A Covered Model is a Claude model whose capabilities—for example in software engineering, agentic workflows, scientific reasoning, or cybersecurity—represent a substantial step up from prior generations and create elevated risk if misused. Because some forms of misuse only become detectable across many requests, these models require safeguards that operate over a retained window of usage data rather than on a single request at a time.

Anthropic may designate certain models as "Covered Models" when their capabilities warrant additional safeguards or other treatment. When a model is designated as a Covered Model, it will be added to the list below and the policies on this page take effect for that model on every surface where it is offered.

## Current Covered Models

| **Model**         | **Designation date** | **Status**               | **Availability**                                                                                     |
| ----------------- | -------------------- | ------------------------ | ---------------------------------------------------------------------------------------------------- |
| Claude Opus 5.6   | December 21, 2026    | Generally available      | Claude applications, Claude Platform, Amazon Bedrock, Google Cloud Agent Platform, Microsoft Foundry |
| Claude Mythos 5.2 | November 9, 2026     | Limited availability     | Limited access (approved partners)                                                                   |
| Claude Fable 5.2  | November 9, 2026     | Generally available      | Claude applications, Claude Platform, Amazon Bedrock, Google Cloud Agent Platform, Microsoft Foundry |
| Claude Mythos 5.1 | August 31, 2026      | Limited availability     | Limited access (approved partners)                                                                   |
| Claude Fable 5.1  | August 31, 2026      | Generally available      | Claude applications, Claude Platform, Amazon Bedrock, Google Cloud Agent Platform, Microsoft Foundry |
| Claude Mythos 5   | June 9, 2026         | Limited availability<br> | Limited access (approved partners)                                                                   |
| Claude Fable 5    | June 9, 2026         | Generally available      | Claude applications, Claude Platform, Amazon Bedrock, Google Cloud Agent Platform, Microsoft Foundry |

*We will update this list as new models are designated or as existing designations change.*

## Policies that apply to Covered Models

The following policies apply to every Covered Model listed above, on every platform where it is available (Claude apps, Claude Platform, Amazon Bedrock, Google Cloud Agent Platform, and Microsoft Foundry). For eligible customers, some of these policies work differently. See**[Zero data retention and Enterprise Frontier Safeguards](#h_077fc48764)** below.

### Data retention

- **30-day minimum retention by default.** Prompts and model completions are retained for at least 30 days and then automatically deleted, unless they are subject to a safety investigation or we are legally required to maintain them. Accordingly, zero data retention (ZDR) is not available in workspaces, Claude Enterprise organizations, or third party platforms (e.g. Azure Subscriptions) where Covered Models can be accessed, except as described in these policies.

- Eligible organizations may be able to use ZDR with certain Covered Models. See **[Zero data retention and Enterprise Frontier Safeguards](#h_077fc48764)** below. Other customers with ZDR can continue to use Claude models not listed on this page under their existing settings and agreements.

- Learn more about data retention practices for Covered Models here:[**Data retention practices for Covered Models**](https://support.claude.com/en/articles/15425996).

### Use and review of retained data

- **How retained data is used.** Information about how Anthropic uses inputs, outputs, and other information from commercial and consumer plans can be found in our Privacy Center:

  - **[Commercial Customers](https://privacy.claude.com/en/collections/10663361-commercial-customers)**

  - **[Consumers](https://privacy.claude.com/en/collections/10663362-consumers)**

- **Automated review by default.** Retained data is assessed by automated safety systems designed to flag harmful content.

### Security and privacy controls

- **Information security program.** Retained data is protected by Anthropic’s documented information security program, with breach notification in accordance with organizations’ agreements with Anthropic and our Data Processing Addendum.

### Availability and access

- **All surfaces.** These policies follow the model. They apply wherever Covered Models are offered, including third-party cloud platforms.

- **Eligibility.** Some Covered Models (such as Claude Mythos 5) are available only to approved partners under limited access programs. See the table above for current availability.

- **Enablement.** Contact your Anthropic account team to inquire about limited-availability models, grants, or our security and privacy controls.

- **BAA customers.** If your organization uses Anthropic’s HIPAA-ready services under a Business Associate Agreement (BAA), see **[Covered Models under Anthropic’s BAA](https://support.claude.com/en/articles/15455031)** for which configurations can access Covered Models as Eligible Services.

## Zero data retention and Enterprise Frontier Safeguards

All commercial customers can use Claude Fable 5.2, Fable 5.1, Fable 5, and Opus 5.6 today under the standard policies described above. For organizations whose privacy or regulatory obligations make Anthropic-held data retention difficult, **[Enterprise Frontier Safeguards](https://claude.com/resources/articles/zero-data-retention-with-enterprise-frontier-safeguards)** (EFS) provides automated safety monitoring while remaining compatible with ZDR. With EFS, customers store the retained data for 30 days in cloud storage they control, and review and respond to any Safety Cases that monitoring creates.

EFS is now in public beta on the Claude Platform, Claude Platform on AWS, Amazon Bedrock, and Claude on Google Cloud. Support for EFS in Microsoft Foundry is coming soon. On Amazon Bedrock and Claude on Google Cloud (Google Managed), EFS is operated by your cloud provider, and some controls and data retention may differ during public beta. Eligible customers will be notified with instructions on how to get started. To learn more, see the **[developer docs](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/overview)** and **[security whitepaper](https://trust.anthropic.com/resources?s=a7lwkeieqk3ggz29k954j&name=enterprise-frontier-safeguards:-technical-overview)**.

Companies building products on Claude can now offer their eligible customers zero data retention (ZDR) with Enterprise Frontier Safeguards (EFS), available today in public beta. Read the developer docs to learn **[how to set up EFS](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/platforms)**.

To make the transition smooth, eligible customers will receive the option to use Legacy ZDR with Fable 5.2, Fable 5.1, and Fable 5 for their own internal business applications. For Fable models, this arrangement is available for a limited time and is intended to be a transition to EFS. Anthropic or your cloud provider will contact eligible organizations directly. Companies can also apply using the **[form in the Verification Portal](https://portal.anthropic.com/programs/efs-application)**. Individuals can register their interest using **[this form](https://claude.com/form/enterprise-frontier-safeguards)**.

Legacy ZDR remains available on Claude Opus 5.6 for eligible enterprises. If your organization is eligible and has Legacy ZDR today, you can use it for your own internal use and for products whose users can't prompt Claude, once your eligibility is confirmed and you've accepted any required terms. Other organizations can use Claude Opus 5.6 with 30-day retention, and keep any ZDR they have on Claude Opus 5.5 and earlier. Different rules apply in the **[Cyber Verification Program](https://support.claude.com/en/articles/14604842)**.

**Important:** Enterprise Frontier Safeguards (EFS) isn't a HIPAA-eligible service and isn't covered under your Business Associate Agreement (BAA). Don't send protected health information (PHI) to an organization that uses EFS. If your BAA coverage relies on a Legacy Zero Data Retention (ZDR) arrangement, continue to use a Legacy ZDR organization for workloads that process PHI. Otherwise, use a separate organization with HIPAA readiness turned on.

Certain products built on Claude may extend the option to use ZDR with these models to their own eligible business customers under terms agreed with Anthropic, and we are working to broaden product support over time.

This arrangement affects only the retention and review of stored data. The Usage Policy, real-time safety classifiers, and Anthropic's enforcement systems continue to apply to all traffic, and Anthropic may modify or withdraw the arrangement, including in response to misuse.