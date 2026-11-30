---
title: User profiles
url: https://platform.claude.com/docs/en/manage-claude/user-profiles
description: User profiles tell Anthropic which of your customers each request is for. Then, a restriction or ban can apply to one of them, not your whole organization.
---

When you call the Claude API, Anthropic ties each request to your organization. If your customers (“end customers”) use Claude through your product or platform, even without seeing the name Claude, their requests arrive under your organization too. For example, you might run a support chatbot that your app’s users talk to or resell API access to developers, such as through a gateway. Without user profiles, one end customer’s usage can lead to a restriction or a ban on your whole organization.

User profiles tell Anthropic which of your end customers each API request is for. Then, a restriction or a ban can apply to that one end customer instead of your whole organization. If only your own company uses Claude, you don’t need user profiles.

When you create a user profile for an end customer, Anthropic gives it an opaque ID that holds none of the details you provide. You send that ID with every request you make for that end customer.

## Choose your path

* [How user profiles work](https://platform.claude.com/docs/en/manage-claude/user-profiles/how-user-profiles-work): if you’re new to user profiles or aren’t sure you need them.
* [Create user profiles and attribute requests](https://platform.claude.com/docs/en/manage-claude/user-profiles/attribute-requests): if you write the code that creates user profiles and sends a user profile’s ID on each request.
* [Use user profiles on a cloud platform](https://platform.claude.com/docs/en/manage-claude/user-profiles/platforms): if you use Claude through a cloud platform.
* [Manage user profiles](https://platform.claude.com/docs/en/manage-claude/user-profiles/manage-profiles): if an end customer’s details change or Anthropic restricts or bans one of your end customers.
* [Send an end customer a link to the Verification Portal](https://platform.claude.com/docs/en/manage-claude/user-profiles-verification-portal): if an end customer wants to use an Anthropic program, such as the Cyber Verification Program, through your platform.
