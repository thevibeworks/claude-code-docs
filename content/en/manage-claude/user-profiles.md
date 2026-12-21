---
title: User profiles
url: https://platform.claude.com/docs/en/manage-claude/user-profiles
description: User profiles let Anthropic tell your customers' traffic apart without requiring you to disclose identifying information. Then, a restriction or ban can apply to one user profile, not your whole organization.
---

When you call the Claude API, Anthropic ties each request to your organization. If your customers (“end customers”) use Claude through your product or platform, even without seeing the name Claude, their requests arrive under your organization too. For example, you might run a support chatbot that your app’s users talk to or resell API access to developers, such as through a gateway. Without user profiles, one end customer’s usage can lead to a restriction or a ban on your whole organization.

User profiles let Anthropic tell each end customer’s API traffic apart from your own usage and from your other end customers’ traffic. Then, a restriction or a ban can apply to one user profile instead of your whole organization. You don’t need to share identifying information about your end customers to create or use user profiles. If only your own company uses Claude, you don’t need user profiles.

When you create a user profile for an end customer, Anthropic gives it an opaque ID that holds none of the details you provide. You send that ID with every request you make for that end customer.

Whether you need user profiles [depends on who the requests are for](https://platform.claude.com/docs/en/manage-claude/user-profiles/how-user-profiles-work#when-to-use-it).

To set up user profiles, you need to do the following:

1. [Create a user profile for each end customer](https://platform.claude.com/docs/en/manage-claude/user-profiles/attribute-requests), and send the user profile’s ID on every request you make for them.
2. [Check that your end customers’ requests carry a user profile ID](https://platform.claude.com/docs/en/manage-claude/user-profiles/attribute-requests#check-your-traffic).
3. If you offer your end customers zero data retention (ZDR) in [promptable offerings](https://platform.claude.com/docs/en/manage-claude/user-profiles/promptable-offerings) on [certain models](https://platform.claude.com/docs/en/manage-claude/api-and-data-retention#model-specific-data-retention-requirements), accept terms that cover their traffic. Then, check which end customers are eligible and split your traffic into workspaces. You can start this step before you finish the others. See [Offer zero data retention to your end customers](https://platform.claude.com/docs/en/manage-claude/user-profiles/offer-zero-data-retention).

If you use Claude through a cloud platform, start with [Use user profiles on a cloud platform](https://platform.claude.com/docs/en/manage-claude/user-profiles/platforms). If you plan to offer ZDR, first ask your account team whether you can.

## Choose your path

* [How user profiles work](https://platform.claude.com/docs/en/manage-claude/user-profiles/how-user-profiles-work): if you’re new to user profiles or aren’t sure you need them.
* [Create user profiles and attribute requests](https://platform.claude.com/docs/en/manage-claude/user-profiles/attribute-requests): if you write the code that creates user profiles and sends a user profile’s ID on each request.
* [Check which end customers are eligible](https://platform.claude.com/docs/en/manage-claude/user-profiles/check-eligibility): if you offer zero data retention (ZDR) to your end customers and have to check which ones are eligible.
* [Let end customers apply for zero data retention](https://platform.claude.com/docs/en/manage-claude/user-profiles/end-customer-applications): if Anthropic told you that your end customers apply to Anthropic for ZDR, so you don’t check them yourself.
* [Offer zero data retention to your end customers](https://platform.claude.com/docs/en/manage-claude/user-profiles/offer-zero-data-retention): if you offer ZDR to your end customers and have to accept terms that cover their traffic.
* [Use user profiles on a cloud platform](https://platform.claude.com/docs/en/manage-claude/user-profiles/platforms): if you use Claude through a cloud platform.
* [Manage user profiles](https://platform.claude.com/docs/en/manage-claude/user-profiles/manage-profiles): if an end customer’s details change or Anthropic restricts or bans one of your user profiles.
* [Send an end customer a link to the Verification Portal](https://platform.claude.com/docs/en/manage-claude/user-profiles-verification-portal): if an end customer wants to use an Anthropic program, such as the Cyber Verification Program, through your platform.
* [Offer Enterprise Frontier Safeguards to your customers](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/platforms): if you accept the Enterprise Frontier Safeguards (EFS) terms and offer EFS to your end customers.
