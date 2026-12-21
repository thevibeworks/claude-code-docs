---
title: How user profiles work
url: https://platform.claude.com/docs/en/manage-claude/user-profiles/how-user-profiles-work
description: User profiles let Anthropic tell your customers' traffic apart from yours and from each other, with no identifying information required. Learn when you need them.
---

A user profile lets Anthropic tell one customer’s requests apart from yours and other customers’, whether that customer is a person or a company. It matters when your customers (“end customers”) use Claude through your product or platform, because their requests arrive under your organization. With a user profile for each end customer, a safety restriction or ban can apply to one user profile instead of your whole organization. Creating and using a user profile doesn’t require identifying information about the end customer.

## How it works

Suppose your platform serves two companies through your organization. You create a user profile for each and send that user profile’s ID on the company’s requests. If one company’s requests lead to a safety enforcement action, such as a [restriction or a ban](https://platform.claude.com/docs/en/manage-claude/user-profiles/manage-profiles#check-whether-anthropic-has-restricted-or-banned-a-profile), it can apply to that company’s user profile. When it does, the other company’s requests are unaffected.

Without user profiles, all of those requests arrive under your organization, and at most a free-text [`metadata.user_id`](https://platform.claude.com/docs/en/api/messages/create) tells them apart. Anthropic runs automated safety classifiers over API traffic, so one end customer can then trigger an enforcement action that applies to your whole organization.

You create a user profile once for each end customer, and Anthropic gives it an opaque ID that holds none of the details you provide. You send that ID on every request you make for that end customer. Any details you add, such as a name or metadata, are optional. To start, see [Create user profiles and attribute requests](https://platform.claude.com/docs/en/manage-claude/user-profiles/attribute-requests).

On their own, user profiles don’t change billing or pricing. If you use [Linked billing](https://platform.claude.com/docs/en/manage-claude/oauth-apps/linked-billing), a user profile is also how you identify the customer to bill.

### What a user profile contains and how Anthropic uses it

A user profile contains only what you send about the end customer, plus any [program status](https://platform.claude.com/docs/en/manage-claude/user-profiles-verification-portal#after-the-end-customer-links-the-profile) or enforcement status that Anthropic sets. It doesn’t contain conversation content. Anthropic uses the details you send to attribute requests, to monitor for abuse, for enforcement of the [Usage Policy](https://www.anthropic.com/legal/aup), and to enable application and access to trusted access programs. Anthropic doesn’t verify the details.

Anthropic processes user profiles in accordance with the [Privacy Policy](https://www.anthropic.com/legal/privacy). The [feature eligibility tables](https://platform.claude.com/docs/en/manage-claude/api-and-data-retention#feature-eligibility) cover how long Anthropic keeps user profile data.

How much you send is up to you, because every field is optional. A [`POST /v1/user_profiles`](https://platform.claude.com/docs/en/api/user_profiles/create) request can even send an empty JSON object, `{}`. Without an `access_type`, the request makes an [`application` user profile](https://platform.claude.com/docs/en/manage-claude/user-profiles/attribute-requests#decide-who-gets-a-profile), the type for end customers who use your product. A fuller request adds other details:

```json
{
  "external_user_details": {
    "entity_type": "individual",
    "country": "ES",
    "reference_id": "user-4821",
    "onboarded_at": "2026-03-15T10:00:00Z",
    "account_status": "active",
    "email_hash": "8fac453d04351152e705c17d1ce2a0f079400e2a0edf662e97d803427fd608c9"
  },
  "metadata": {
    "plan": "pro"
  }
}
```

Either request returns the user profile with its `uprof_` ID, as in the [example response](https://platform.claude.com/docs/en/manage-claude/user-profiles/attribute-requests#send-the-create-request). For the rules on these fields, see [Details that a user profile can hold](https://platform.claude.com/docs/en/manage-claude/user-profiles/attribute-requests#what-to-tell-anthropic-about-an-end-customer).

## When to use it

User profiles are for you if you offer Claude in a product or service to people outside your company. That goes for gateways, routers, and resellers too.

Whether you need user profiles depends on who the requests are for:

| Requests | User profiles |
| ----- | ----- |
| For end customers who get [zero data retention (ZDR)](https://platform.claude.com/docs/en/manage-claude/user-profiles/offer-zero-data-retention) from you on [certain models](https://platform.claude.com/docs/en/manage-claude/api-and-data-retention#model-specific-data-retention-requirements) | Required |
| For end customers who use an Anthropic program, such as the Cyber Verification Program, through your platform | Required |
| For your other end customers | Required if Anthropic has told you that your platform must use user profiles |
| For your own usage | Not needed |

On [certain models](https://platform.claude.com/docs/en/manage-claude/api-and-data-retention#model-specific-data-retention-requirements), you need terms before you offer end customers ZDR in [promptable offerings](https://platform.claude.com/docs/en/manage-claude/user-profiles/promptable-offerings). Ask your account team whether this applies to the models you offer and by what date to set up user profiles. You don’t need the [ZDR terms](https://platform.claude.com/docs/en/manage-claude/user-profiles/offer-zero-data-retention) to offer any model with standard data retention.

An end customer’s approval for an Anthropic program, such as the [Cyber Verification Program](https://support.claude.com/en/articles/14604842), belongs to them, not to your platform. For how it might apply through your platform, see [Send an end customer a link to the Verification Portal](https://platform.claude.com/docs/en/manage-claude/user-profiles-verification-portal).

If Anthropic hasn’t told you that your platform needs user profiles, or you aren’t sure about part of your product, ask your account team. If you don’t have one, ask [Anthropic support](https://support.claude.com/en/articles/9015913-how-to-get-support).

End users are the people outside your company who use your product or service. If your end users cannot direct or prompt the model, ask your account team before you create any user profiles.

If you offer end customers [Enterprise Frontier Safeguards](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/overview) or offer them zero data retention on [certain models](https://platform.claude.com/docs/en/manage-claude/api-and-data-retention#model-specific-data-retention-requirements), first [classify each offering](https://platform.claude.com/docs/en/manage-claude/user-profiles/promptable-offerings#classify-an-offering). The classification sets how many user profiles you need.
