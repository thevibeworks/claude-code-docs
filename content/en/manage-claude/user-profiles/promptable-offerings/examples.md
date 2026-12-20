---
title: Examples of promptable and non-promptable offerings
url: https://platform.claude.com/docs/en/manage-claude/user-profiles/promptable-offerings/examples
description: Typical promptable and non-promptable offerings and similar products that get different classifications.
---

Each example here is a typical version of its product, classified with the test in [Promptable and non-promptable offerings](https://platform.claude.com/docs/en/manage-claude/user-profiles/promptable-offerings). Your product might work differently, so classify it by what your end customers can do.

## Promptable offerings

| Offering | What end customers can do | What they get back |
| ----- | ----- | ----- |
| Coding assistant | Describe any feature, fix, or script | Code and explanations |
| General-purpose assistant | Ask anything, including in an assistant built for one profession | Claude’s answers as written |
| Model gateway or resold API access | Send their own prompts | Claude’s responses, passed through |
| Agent or app builder | Write instructions for agents of their own | Whatever those agents produce |
| Open-ended drafting tool | Request a document, then direct edits to any part of it | Text on any subject they steer it to |
| Video generator | Describe any scene | A video of whatever they described |

## Non-promptable offerings

| Offering | What end customers can do | What they get back | Reason |
| ----- | ----- | ----- | ----- |
| Product descriptions | Browse a catalog | Descriptions written from your product data | Fixed output |
| Expense categorization | Submit a transaction | A category from your list | Fixed output |
| Meeting recap | Hold a meeting | A summary of the meeting | Limited instructions |
| Retail shopping assistant | Describe what they want in their own words | Matching listings from your catalog | Limited output |
| Travel search | Describe a trip in their own words | Hotels or flights from your inventory | Limited output |
| Airline support assistant | Ask a question in their own words | Answers drawn only from your flight data, policies, and their bookings | Limited output, with each answer checked against those sources before display and other requests declined |
| Fraud check | Make a purchase | “Approved” or “declined” | Limited instructions and output |

## Similar products, different classifications

Small product decisions can change the answer.

| Product | Non-promptable | Promptable |
| ----- | ----- | ----- |
| Support assistant | If it answers only from your help content and declines everything else | If end customers can also have it write code or an essay |
| Domain or company-data assistant | Only if it answers solely from sources you control, checks each reply against them, and declines everything else | If end customers can ask in their own words and get Claude’s answers as written, even when the assistant covers one field or only their company’s documents |
| Meeting recap | If only you write the instructions, and end customers can’t add to or change them | If end customers can get open-ended output by tailoring the instructions in their own words, prompting edits to the recap, or opening a chat |
| Shopping assistant | If it returns catalog listings | If it returns Claude’s unrestricted replies alongside catalog listings |
| Document or podcast summarizer | If it summarizes whatever the end customer links to and nothing else | If an end customer can put instructions in the file or episode, and Claude follows them |

## More reference

<CardGroup cols={2}>
  <Card title="Guardrails that make an offering non-promptable" icon="shield" href="https://platform.claude.com/docs/en/manage-claude/user-profiles/promptable-offerings/guardrails">
    Enforce the limits of a non-promptable offering.
  </Card>
</CardGroup>

## Related topics

<CardGroup cols={2}>
  <Card title="Requirements for promptable and non-promptable offerings" icon="list" href="https://platform.claude.com/docs/en/manage-claude/user-profiles/promptable-offerings/requirements">
    What each classification requires.
  </Card>
</CardGroup>
