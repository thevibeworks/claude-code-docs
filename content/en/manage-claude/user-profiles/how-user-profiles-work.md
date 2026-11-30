---
title: How user profiles work
url: https://platform.claude.com/docs/en/manage-claude/user-profiles/how-user-profiles-work
description: A user profile tells Anthropic which of your customers a request to Claude is for. Learn why that matters and when you need one.
---

A user profile tells Anthropic which of your customers a request to Claude is for, whether that’s a person or a company. It matters when your customers (“end customers”) use Claude through your product or platform, because their requests arrive under your organization. With a user profile for each end customer, a safety restriction or ban can apply to that one end customer instead of your whole organization.

## How it works

Suppose your platform serves two companies through your organization. You create a user profile for each and send that user profile’s ID on the company’s requests. If one company’s requests lead to a safety enforcement action, such as a [restriction or a ban](https://platform.claude.com/docs/en/manage-claude/user-profiles/manage-profiles#check-whether-anthropic-has-restricted-or-banned-a-profile), it can apply to that company’s user profile. When it does, the other company’s requests are unaffected.

Without user profiles, all of those requests arrive under your organization, and at most a free-text [`metadata.user_id`](https://platform.claude.com/docs/en/api/messages/create) tells them apart. Anthropic runs automated safety classifiers over API traffic, so one end customer can then trigger an enforcement action that applies to your whole organization.

You create a user profile once for each end customer, and Anthropic gives it an opaque ID that holds none of the details you provide. You send that ID on every request you make for that end customer. Any details you add, such as a name or metadata, are optional. To start, see [Create user profiles and attribute requests](https://platform.claude.com/docs/en/manage-claude/user-profiles/attribute-requests).

On their own, user profiles don’t change billing or pricing. If you use [Linked billing](https://platform.claude.com/docs/en/manage-claude/oauth-apps/linked-billing), a user profile is also how you identify the customer to bill.

### What a user profile contains and how Anthropic uses it

A user profile contains only what you send about the end customer, plus any [program status](https://platform.claude.com/docs/en/manage-claude/user-profiles-verification-portal#after-the-end-customer-links-the-profile) or enforcement status that Anthropic sets. It doesn’t contain conversation content. Anthropic uses the details you send to attribute requests, to monitor for abuse, for enforcement of the [Usage Policy](https://www.anthropic.com/legal/aup), and to enable application and access to trusted access programs. Anthropic doesn’t verify the details.

Anthropic processes user profiles in accordance with the [Privacy Policy](https://www.anthropic.com/legal/privacy). The [feature eligibility tables](https://platform.claude.com/docs/en/manage-claude/api-and-data-retention#feature-eligibility) cover how long Anthropic keeps user profile data.

How much you send is up to you. For example, this [`POST /v1/user_profiles`](https://platform.claude.com/docs/en/api/user_profiles/create) request sends only the end customer’s name:

```json
{
  "name": "Ana García"
}
```

Every field is optional, so you can send an empty JSON object, `{}`, instead. Without an `access_type`, the request makes an [`application` user profile](https://platform.claude.com/docs/en/manage-claude/user-profiles/attribute-requests#decide-who-gets-a-profile) for an end customer who uses your product. A fuller request adds other details:

```json
{
  "name": "Ana García",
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

Each of these returns the user profile with its `uprof_` ID, as in the [example response](https://platform.claude.com/docs/en/manage-claude/user-profiles/attribute-requests#send-the-create-request). For the rules on these fields, see [What to tell Anthropic about an end customer](https://platform.claude.com/docs/en/manage-claude/user-profiles/attribute-requests#what-to-tell-anthropic-about-an-end-customer).

## When to use it

Use user profiles if you operate a platform, operate a gateway, or resell API access. The requests you send for your end customers arrive under your organization. Your own usage doesn’t need a user profile.
