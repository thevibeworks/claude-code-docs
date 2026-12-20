# What happens to a user's data when they are removed from a Team or Enterprise organization?

This article explains what happens to projects, chats, and skills when a member is removed from your Team or Enterprise plan organization.

## Delete individual accounts within an organization

If you are a non-Owner member of a Team or Enterprise plan, you will need to contact an organization Owner to have your account removed.

Removing a user from your organization doesn’t delete their account or data. If you’re an Owner or Primary Owner, you can ask Support to permanently delete a removed user’s account:

1. If you need a copy of the user’s data, run an organization **[data export](https://support.claude.com/en/articles/13346720)** from the Primary Owner’s account first. The export still includes a removed user’s data. It lists the user’s artifacts as links, not copies. You may not be able to open private ones, and the links stop working once the account is deleted. Data exports don't include the new version of projects (beta) yet.

2. If your organization provisions users through SCIM, remove the user in your identity provider (IdP). Otherwise, they may be provisioned again.

3. **[Contact Support](https://support.claude.com/en/articles/9015913-how-to-get-support)** from your own email address. Include the user’s email address, and confirm in writing that their account should be deleted.

**Important:** Deletion is permanent and can’t be undone. This also deletes any personal Claude account the user has with that email address, including its chats. It doesn't delete the chats and other data they created in your organization.

## Delete organization-level accounts

For help with deleting your organization’s Team or Enterprise plan, please **[reach out to our Support team](https://support.claude.com/en/articles/9015913-how-to-get-support)**. Note that organization level account deletion requests must be made by your account's Primary Owner.

## Will a user’s projects still be accessible after removing them?

Once a user is removed from your Team or Enterprise organization, whether remaining members can access their projects or not depends on the project's visibility settings.

### Private projects

If the project’s visibility was set to private, other members of the organization will not be able to access it once the team member has been removed from the account. If a team member knows they're working on something in a private project they want to pass on, they will need to adjust the project’s permissions so either everyone in the organization can edit it, or invite specific users and grant them "Can edit" permissions.

In the new version of projects (beta), projects stay with the removed user's account, and other members can't open them. If the account is re-added, its projects come back.

### Shared projects

If a deleted team member shared their project with the entire organization, it will appear under the "Team" tab where remaining members can view or edit the project, depending on their permissions. If the deleted team member shared the project with specific users only, it will appear under the "Shared with me" tab for those specific users after the member is removed from the organization.

## Will a user’s chats still be accessible after removing them?

When a user is removed from your Team or Enterprise organization, remaining members will no longer be able to access their chats. This applies to chat snapshots that are shared with the organization. After the user who created the chat is removed, remaining members will see this message when they try to access any shared chat URLs: "Conversation not found. The requested conversation either doesn't exist or you don't have permission to access it."

Note that the removed user’s data will still be included in any **[data exports](https://support.claude.com/en/articles/9450526-how-can-i-export-my-claude-data)** run by your organization’s Primary Owner. For Enterprise organizations specifically, the removed user’s data will still be subject to any configured **[custom data retention settings](https://support.claude.com/en/articles/10440198-custom-data-retention-controls-for-enterprise-plans)**. Custom data retention doesn’t cover memory of members who have left your organization.

Data exports don't include the new version of projects (beta) yet.

## Will a user's skills still be accessible after removing them?

Removing a user from your Team or Enterprise organization doesn't delete the skills they uploaded to their own account. Skills the user uploaded and never shared stay on their account and remain recoverable. If the user is later added back to the organization with the same email address, those skills will reappear in **[their skills list](https://claude.ai/customize/skills/yours)**, where they can download them.

## Will a user’s artifacts still be accessible after removing them?

Artifacts shared with your organization stay shared. On Enterprise plans, they stay on Explore only if someone turned on "Show on Explore," an owner added them, or they're featured. On Team plans, they stay on Explore. An owner can remove them from Explore, stop sharing them, or delete them in **Organization settings > Artifacts**. Legacy artifacts aren’t listed there.

## What happens if a member is re-added to an organization?

If a team member is removed and later added back to the same organization using the same email address, previous chats, projects, and skills will be restored. The Primary Owner can also always export the member's project data and chats (note that customer data retention settings may impact this, and data exports don’t include the new version of projects (beta) yet).

To learn more about Anthropic’s data retention periods see **[here](https://privacy.claude.com/en/articles/7996866-how-long-do-you-store-my-organization-s-data)**.