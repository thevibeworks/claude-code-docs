---
title: Roles for the Security posture page
url: https://platform.claude.com/docs/en/manage-claude/compliance-security-posture/roles
description: Learn what each role lets a member do on the Security posture page and who can read, change, and delete its comments.
---

You might want a member of your organization to attest on the Security posture page in claude.ai without making that member an Owner. A custom role can do that.

A member’s role determines whether the member can see the page, attest on it, or turn it off and on. A member’s role does not change which comments the page displays to that member. For controls, attestations, comments, and end dates, see [Security posture in the Compliance API](https://platform.claude.com/docs/en/manage-claude/compliance-security-posture/overview).

Use the table in [How it works](https://platform.claude.com/docs/en/manage-claude/compliance-security-posture/roles#how-it-works) to choose a role for a member. A role gives access to the page only if Security posture is available to your organization. See [Security posture availability](https://platform.claude.com/docs/en/manage-claude/compliance-security-posture/overview#availability).

The page is at [claude.ai > Organization settings > Security posture](https://claude.ai/admin-settings/security-center). The sidebar item is **Security posture**, and the page it opens is headed **Security Center**.

## How it works

You can let a member attest on the page without letting that member turn the page off. What a member can do on the page depends on where the member’s access comes from.

You set up custom roles at [claude.ai > Organization settings > Roles](https://claude.ai/admin-settings/roles) and assign them to groups there. If custom roles there have a **Security posture** row on their **Admin permissions** tab, that row can give a custom role access to the page. A custom role gives access to the page only to a member whose role type on the Members page is **Custom**. To a member with another role type, such as **User** or **Admin**, custom roles give no access to the page.

The **Security posture** row is not available in organizations on a [HIPAA-ready Enterprise plan](https://support.claude.com/en/articles/13296973-hipaa-ready-enterprise-plans).

These names come from the **Admin permissions** tab:

* **Owner access** is a row on the tab.
* **Can view** and **Can manage** are settings in the tab’s **Security posture** row.

For each source of a member’s access, the following table shows what the member can do on the page. The last four columns show whether the member can see the page, attest on it, clear an attestation, and turn the page off and on. If more than one row fits a member, the first of those rows applies.

| Access comes from | See | Attest | Clear | Turn off and on |
| ----- | ----- | ----- | ----- | ----- |
| **Owner**, **Primary owner**, or a custom role with **Owner access** | Yes | Yes | Yes | Yes |
| **Can manage** | Yes | Yes | Yes | No |
| **Can view** | Yes | No | No | No |

Whatever gives a member access, the member must hold that role in your organization, not in its [parent organization](https://platform.claude.com/docs/en/manage-claude/compliance-api#how-the-compliance-api-works).

A member whose roles give none of this access cannot see the page.

If custom roles have no **Security posture** row, only these roles give access to the page: **Owner**, **Primary owner**, and custom roles with **Owner access**.

When the Compliance API answers a call, it does not check any member’s access to the page. See [Security posture in the Compliance API](https://platform.claude.com/docs/en/manage-claude/compliance-security-posture/overview).

## Turning the page off and on

<Warning>
  After you turn the page off, the Compliance API’s Security posture endpoint returns 404 for your organization until the page is turned on. See [Security posture availability](https://platform.claude.com/docs/en/manage-claude/compliance-security-posture/overview#availability).
</Warning>

**Turn off Security Center** is in the actions menu at the end of the page’s header row.

While the page is turned off, every member who can see the page gets no results and sees **Security Center is off**. The rest depends on the member:

* A member who can turn the page off and on also sees a **Turn on** button.
* A member whose only access to the page comes from the **Security posture** row gets no **Turn on** button. A notice tells that member to ask an organization owner to turn the page on.

Although the notice names an organization owner, a Primary owner or a member whose custom role has **Owner access** can also turn the page on.

## Who can read, change, and delete comments

A member with **Can view** or **Can manage** sees every comment that the page displays to an Owner, including:

* Comments that other members saved
* Any comment saved before the member got access to the page
* What the page calls “reasons”: comments on an accepted risk for an automatic control or an information-only control

When you give a member **Can view** or **Can manage**, you give that member access to all of these comments.

A member with **Can manage** can also replace and delete comments, including comments that other members saved. See [What Anthropic stores when someone attests](https://platform.claude.com/docs/en/manage-claude/compliance-security-posture/overview#what-anthropic-stores-when-someone-attests).

<Warning>
  Clearing an attestation deletes its comment, whoever clears it. The deletion cannot be undone. For the other costs of a clear, see [Before you clear an attestation](https://platform.claude.com/docs/en/manage-claude/compliance-security-posture/refused-saves#before-you-clear-an-attestation).
</Warning>

The page can refuse to save an attestation because of its comment. Role does not affect these refusals, so they also apply to an Owner. See [Refused saves on the Security posture page](https://platform.claude.com/docs/en/manage-claude/compliance-security-posture/refused-saves).
