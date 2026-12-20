---
title: Requirements for promptable and non-promptable offerings
url: https://platform.claude.com/docs/en/manage-claude/user-profiles/promptable-offerings/requirements
description: Which end customers each kind of offering can serve, how many user profiles each kind needs, and the organization rule that applies to both.
---

These requirements apply when you offer [Enterprise Frontier Safeguards (EFS)](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/overview) to your own customers (“end customers”). Most depend on whether an offering is promptable, as [Promptable and non-promptable offerings](https://platform.claude.com/docs/en/manage-claude/user-profiles/promptable-offerings) explains. For zero data retention (ZDR), start with [Check which end customers are eligible](https://platform.claude.com/docs/en/manage-claude/user-profiles/check-eligibility) instead.

For a non-promptable offering on a [cloud platform](https://platform.claude.com/docs/en/manage-claude/user-profiles/platforms), including Claude Platform on AWS, ask your account team which requirements apply before you create any user profiles. [EFS availability](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/platforms#availability) says where to start on your platform.

## End customers you can serve

For each offering, the classification sets which end customers you can serve with EFS:

* **Promptable:** You can serve only [eligible end customers](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/platforms#confirm-eligibility). They have to be eligible when you first serve them.
* **Non-promptable:** On Claude Platform, you can serve all of the offering’s end customers. Only those who [store their own safety data](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/platforms-customer-bucket) and [review their own Safety Cases](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/flagged-cases) must be eligible.

You can still serve a promptable offering’s [other end customers](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/platforms#other-customers) with standard data retention and human review, as described in [Covered models](https://support.claude.com/en/articles/15425695-covered-models).

## User profiles

For each offering, the classification sets how many [user profiles](https://platform.claude.com/docs/en/manage-claude/user-profiles) you need:

* **Promptable:** Use a single user profile for each end customer, or [two if they serve Claude to their own customers](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/platforms-eligibility-rules#customers-who-serve-claude).
* **Non-promptable:** On Claude Platform, [one user profile](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/platforms-whole-application) marked as non-promptable can cover all of the offering’s end customers except those who [must be eligible](https://platform.claude.com/docs/en/manage-claude/user-profiles/promptable-offerings/requirements#end-customers). Create a separate user profile for each of those.

A [restriction or ban](https://platform.claude.com/docs/en/manage-claude/user-profiles/how-user-profiles-work) on a shared user profile affects every end customer it covers. Don’t send a promptable offering’s traffic under a shared user profile, even if one product has both kinds of offering.

An end customer’s user profile shouldn’t change. If you need to change it, don’t change it more than once in any 30-day period.

[Create user profiles and attribute requests](https://platform.claude.com/docs/en/manage-claude/user-profiles/attribute-requests) shows how to send a user profile’s ID on each request.

## Organization

Use an external organization to serve all of your end customers. Keep it separate from the organization that you use internally. Promptable and non-promptable offerings can share the external organization.

In these cases, serve your end customers from a separate project or account instead. Both kinds of offering can share it:

* **Claude Models on Google Cloud (Google managed):** A separate project
* **Amazon Bedrock:** A separate account

[Use user profiles on a cloud platform](https://platform.claude.com/docs/en/manage-claude/user-profiles/platforms) covers where to create user profiles in these cases.

## Reference

<CardGroup cols={2}>
  <Card title="Examples of promptable and non-promptable offerings" icon="table" href="https://platform.claude.com/docs/en/manage-claude/user-profiles/promptable-offerings/examples">
    Typical offerings of each kind.
  </Card>

  <Card title="Guardrails that make an offering non-promptable" icon="shield" href="https://platform.claude.com/docs/en/manage-claude/user-profiles/promptable-offerings/guardrails">
    Enforce the limits of a non-promptable offering.
  </Card>
</CardGroup>
