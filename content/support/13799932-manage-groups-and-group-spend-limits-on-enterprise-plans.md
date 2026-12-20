# Manage groups and group spend limits on Enterprise plans

Groups and group spend limits are available for Enterprise plan organizations. Owners, Primary Owners, and custom roles with the **Identity & Access** permission set to "Can manage" can go to **[Organization settings > Groups](https://claude.ai/admin-settings/groups)** to manage groups. Owners, Primary Owners, and custom roles with the **Billing** permission set to "Can manage" can go to **[Organization settings > Usage](https://claude.ai/admin-settings/usage)** to manage group spend limits.

## What are groups?

Groups let you organize members into logical collections—by team, department, or any other grouping that fits your organization. Once groups are set up, you can:

- **Set spend limits for groups**, so all members of a group share a per-user spend limit, and optionally give the group one shared monthly budget.

- **Control member access through group memberships and custom roles**, so their capabilities and permissions are determined entirely by the groups they belong to. For additional details, see **[Manage custom roles on Enterprise plans](https://support.claude.com/en/articles/13930452-manage-custom-roles-on-enterprise-plans)**.

- **Let members share resources with a group**, so a project, skill, or plugin shared with the group is available to everyone in it, and access follows membership as it changes. For details, see **[Manage project visibility and sharing](https://support.claude.com/en/articles/9519189-manage-project-visibility-and-sharing)** and **[Provision and manage skills for your organization](https://support.claude.com/en/articles/13119606-provision-and-manage-skills-for-your-organization)**.

Groups can be created manually or synced automatically from your identity provider via SCIM. Each organization can have up to 1000 groups. There's no limit on how many groups a member can belong to, though belonging to more than 250 can slow performance.

In addition to spend limits, Enterprise admins can use groups to control plugin access in chat, Cowork, and Claude Code. Each plugin in your organization's marketplace can have group-level overrides that set it to "Available to install," "Installed by default," "Required," or "Not available" for members of a specific group. For details, see **[Manage plugins for your organization](https://support.claude.com/en/articles/13837433-manage-cowork-plugins-for-your-organization)**.

---

## Create a group

1. Navigate to **[Organization settings > Groups](https://claude.ai/admin-settings/groups)**.

2. Click "Add group."

3. Enter a **Group name**.

4. Optionally enter a **Display name**. The display name replaces the group name on in-product surfaces, like the project sharing picker. Leave it blank to use the group name.

5. Select which custom roles to assign to this group (optional).

6. Under **Visibility settings**, choose who can discover the group, share resources like projects with it, and see its members (optional).

7. Search for and add members, or click "Add all members" to add everyone in your organization.

8. Click "Add group."

**Note:** If SCIM directory sync is enabled, you’ll see a “SCIM Sync” button next to "Add group." Clicking this will manually refresh groups from your identity provider.

## Edit a group

Click any group in the list to open its edit form. You can change the group name and display name, update custom role assignments, change visibility settings, and add or remove members.

To change settings for several groups at once, select them with the checkboxes in the groups list, then click the "Edit settings" button that appears.

**Note:** Groups synced from your identity provider can't be renamed or deleted in Claude, and their members are managed in your identity provider, even if none of your organizations uses SCIM. If your parent organization has no directory connected, you can delete these groups, but you still can't rename them or change their members.

## Delete a group

Click the menu button to the right of any group and select "Delete." Deleting a group doesn't affect the custom roles that were assigned to it and doesn't remove any members from your organization. Deleting a group also removes its access to any projects shared with it. Members lose access to those projects unless they have access another way.

---

## SCIM group sync

If your organization uses SCIM directory sync, groups from your identity provider are automatically synced to Claude. SCIM groups appear with a sync indicator in the groups list.

SCIM groups support custom role assignments and spend limits the same way as manually created groups.

To manually trigger a sync, click “SCIM Sync."

**Note:** Claude supports direct group memberships only. If your identity provider nests groups inside other groups, those relationships are ignored when memberships are pushed via SCIM, and only direct members appear in Claude. Some providers flatten nested memberships before pushing them, which makes members of child groups appear as direct members. Check your provider's SCIM behavior to confirm.

---

## Group visibility

By default, groups appear only on admin surfaces. Visibility settings let you make a group discoverable to members so they can share resources (like projects, skills, or plugins) with it. You set them in the **Visibility settings** section when creating or editing a group.

There are three settings:

- **Discover this group:** Members can find the group by name. This doesn't expose group members, spend limits, or role assignments.

- **Share resources with this group:** Members can share resources, such as projects, skills, and plugins, with the group.

- **See group members:** Members can see who belongs to the group, by name and email address.

For each setting, select **Group members** to grant it to members of that group, or **Everyone** to grant it to everyone in your organization. Leave both unchecked to keep the setting off.

Visibility settings don't affect admin access. Owners, Primary Owners, and custom roles with **Identity & Access** access always see every group.

The **Visibility** column in the groups list shows each group's current state. New visibility settings can take a few minutes to appear in-app.

To feature an artifact on Explore for a group, the person featuring needs to be able to discover the group and share resources with it. This can apply to Owners too. Empty groups don’t appear.

**Important:** Visibility settings are configured per organization. Groups, group membership, and SCIM sync are managed at the parent organization level and shared across child organizations, but visibility settings aren't. An admin changing visibility settings in one organization doesn't affect any other organization.

### Remove a group's access to shared projects, skills, and plugins

Turning off **Share resources with this group** blocks new shares. It doesn't revoke projects already shared with the group. To revoke those:

1. Open the group's edit form.

2. Under **Visibility settings**, select "Remove this group's access to all [number] projects."

3. Save the group.

This revokes existing shares only. It doesn't block future sharing, so turn off **Share resources with this group** as well if you want both.

This option removes the group's access to shared projects, and the number shown counts projects only. The separate skills option removes access to shared skills and plugins. Neither option removes artifacts shared with the group. To remove a group from an artifact, the artifact's owner, or someone who can manage its access, removes the group using the "Share" button on that artifact. Turning off **Share resources with this group** also leaves artifacts already shared with the group in place.

**Note:** Removing a group's access runs in the background. For groups with more than 1000 shared projects, it can take several minutes or longer.

---

## Control member access with custom roles

You can control individual members' feature access entirely through groups and custom roles. When a member's role is set to **Custom**, they have no default capabilities or permissions—their access is determined entirely by the custom roles assigned to their groups. This is different from the User, Admin, or Owner roles, which include built-in permissions.

### Set a member's role to Custom

1. Navigate to **[Organization settings > Members](https://claude.ai/admin-settings/members)**.

2. Find the member and click their role dropdown.

3. Select "Custom."

Owners, Primary Owners, and custom roles with the **User Management** permission set to "Can manage" can change member roles. You can also assign “Custom” at scale by mapping an IdP group using **[group mappings](https://support.claude.com/en/articles/13133195-set-up-jit-or-scim-provisioning)**.

**Important:** If your provisioning mode is SCIM directory sync and group mappings are enabled, each member’s role is set by your IdP group-to-role mapping and managed by the sync, not by the **Members** page. A role that was set to “Custom” before you enabled group mappings (or set another way) is recalculated on the next full sync and reverts to the mapped role. It works until that sync runs, and the reversion isn’t recorded in the audit log, so it can look like custom role permissions stopped applying for no reason.

To keep a member on “Custom,” add them to an IdP group that’s mapped to the “Custom” role in **[Organization settings > Organization and access](https://claude.ai/admin-settings/organization)**, then run a sync. See **[Set up JIT or SCIM provisioning](https://support.claude.com/en/articles/13133195-set-up-jit-or-scim-provisioning)** and **[How SCIM sync works for Enterprise organizations](https://support.claude.com/en/articles/14499648-how-scim-sync-works-for-enterprise-organizations)**.

### Recommended setup

1. Create custom roles with the desired permissions in **[Organization settings > Roles](https://claude.ai/admin-settings/roles)**. For details, see **[Manage custom roles on Enterprise plans](https://support.claude.com/en/articles/13930452)**.

2. Create groups in **[Organization settings > Groups](https://claude.ai/admin-settings/groups)** (or sync them from your identity provider).

3. Assign custom roles to groups.

4. Add members to the appropriate groups.

  1. **Note:** If a member set to a Custom role isn't in any groups, or their groups have no custom roles assigned, they have no permissions and can't access any products. They'll land on their settings page when they sign in.

5. Set each member's organization role to **Custom**.

6. Enable any features at the organization level that you want to control per-group.

The member's effective permissions are now determined by their group memberships and the custom roles assigned to those groups.

**Important:** Always complete steps 1–5 before enabling features at the organization level (step 6). If you enable a feature before changing members' roles to Custom and assigning appropriate custom roles, there's a brief window where some members could access the feature through their previous role. For a detailed walkthrough, see **[Set up role-based permissions on Enterprise plans](https://support.claude.com/en/articles/13930458-set-up-role-based-entitlements-on-enterprise-plans)**.

### Invite new members

When inviting a new member, Owners, Primary Owners, and custom roles with the **User Management** permission set to "Can manage" can select "Custom” as the role.The new member's access is determined by their group memberships after they join.

---

## Group spend limits

Group spend limits let you control spending across your organization by assigning per-user monthly spend limits to groups. Instead of setting spend limits for each member individually, you can set a limit on a group and have it apply to every member of that group.

Group spend limits work alongside individual spend limits. If a member has an individual spend limit set, their individual limit takes precedence over any group limit.

A pooled budget only starts counting spend after it is created and resets each month.

### Set a group spend limit

1. Navigate to **[Organization settings > Usage](https://claude.ai/admin-settings/usage)**.

2. Select the "By group/tier" tab.

3. Find the group and click the menu button to the right, then "Edit limit" or "Edit limit and budget," whichever you see.

4. Enter an amount under **Individual limit** (the group's limit for each member), or click "Add individual limit" first if you see it. If you see **Member monthly limit** instead, select "No member limit," or "Set amount" and enter an amount.

5. Click "Save."

If the group isn't in the table, it doesn't have a spend limit yet. To add one, click the "+" button (Add spend limit) above the table, select the group, and set a monthly spend limit, clicking "Add individual limit" first if you see it. If a suggested pooled budget is filled in, clear it unless you want one. Then click "Add spend limit" or "Add pooled budget," whichever you see. The spend limit applies to all members of the group. Members who also have an individual spend limit set are governed by their individual limit instead.

### Choose how multi-group spend limits resolve

If a member belongs to more than one group with a spend limit, the **When members have more than one limit** setting (previously **Member limit from groups**) controls which limit applies.

1. Navigate to **[Organization settings > Usage](https://claude.ai/admin-settings/usage)**.

2. Find **When members have more than one limit** in the **Spending defaults** section.

3. Select "Highest limit" or "Lowest limit" (previously "Higher group limit" and "Lower group limit") from the dropdown.

Select "Lowest limit" to set a broad limit on a large group and create subgroups with tighter budgets. Select "Highest limit" to set a conservative baseline on a large group and grant more headroom to specific teams.

### How spend limits are resolved

When determining a member's effective spend limit, the system evaluates in this order:

1. **Individual limit**—if the member has an individual spend limit set, that limit applies regardless of group membership.

2. **Group limit**—if the member has no individual limit, the system checks their group memberships. If the member belongs to multiple groups with spend limits, your **When members have more than one limit** setting determines whether the highest or lowest limit applies.

3. **No individual or group limit**—if the member has no individual limit and belongs to no groups with spend limits or pooled budgets, the default limit for their seat type applies. If that default is "Unlimited," no spend limit is applied. No spend limit is applied if "Highest limit" is selected and one of their groups is set to "No member limit." If a member with no individual or group limit is blocked and **[Organization settings > Usage](https://claude.ai/admin-settings/usage)** shows "Not set" for their seat type, no default limit is saved for that seat type. To fix this, set a limit for that seat type, even "Unlimited."

For a view of how spend limits are affecting your organization, see the **Blocked by a spend limit** section at the top of **[Organization settings > Usage](https://claude.ai/admin-settings/usage)**. **Blocked by a spend limit** is built for usage-based Enterprise plans. Orgs without usage-based seats only see how many members are blocked or near their limit right now. Learn more about **[monitoring usage and spend on Enterprise plans](https://support.claude.com/en/articles/11526368-how-am-i-billed-for-my-enterprise-plan#h_ae17ec8236)**.