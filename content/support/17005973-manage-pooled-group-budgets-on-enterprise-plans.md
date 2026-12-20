# Manage pooled group budgets on Enterprise plans

A **[pooled group budget](https://claude.com/resources/articles/smart-reports-surveys-pooled-budgets)** gives a group one shared monthly amount that all its members draw from, on top of each user's own monthly spend limit. This article explains how pooled budgets work and how to set, prioritize, and monitor them.

Pooled group budgets are available on usage-based Enterprise plans and on Standard or Premium seat plans with usage credits enabled. Primary Owners, Owners, and custom roles with the **Billing** permission set to "Can manage" can set pooled budgets in **[Organization settings > Usage](https://claude.ai/admin-settings/usage)**.

## How pooled budgets work

A group spend limit applies to each group member separately, so every member gets the same monthly limit. A pooled budget adds one shared amount for the whole group.

Every request counts against both the user's own monthly spend limit and the group's pooled budget. The user stops when their own limit runs out, or when every pooled budget they can use is used up. When the pooled budget is used up, usage pauses for group members with no other pooled budget left until you raise the budget or it resets for the new month. After you raise it, group members can send messages again right away.

On Standard and Premium seat plans, pooled budgets only apply to **[usage credits](https://support.claude.com/en/articles/12005970)**. Seat-included usage does not count against a pooled budget. When a member's pooled budgets are used up, they can still use what their seat includes but are unable to use usage credits.

If the **When members have more than one limit** setting is "Lowest limit," the seat-type default limit isn't counted for members of a group with an active pooled budget above $0, unless that default is $0. Those members can spend past the seat limit, up to any other limit that applies to them, such as the pooled budget. The seat-type default limit counts again if you pause or remove the budget and the member has no other such budget.

**Note:** A pooled budget isn't an equal share for each person. If you set the member monthly limit to the pooled budget divided by the number of group members, you're back to one-person limits and lose the benefit of a shared budget. Set the member monthly limit as a guard rail against unusually high use by one person.

## Before you start

Check the following before you set a pooled budget:

- The group exists in **[Organization settings > Groups](https://claude.ai/admin-settings/groups)**. Learn more about **[managing groups and group spend limits on Enterprise plans](https://support.claude.com/en/articles/13799932)**.

- Usage credits are enabled (Standard and Premium seat plans only). The spend limits table doesn't appear until they are.

- You've picked a group to start with. A single team with a clear owner is a good first choice.

## Choose starting amounts

If the group already has limits, look for "Switch to a pooled budget" when you set the budget. It suggests a pooled budget equal to the group's current limits added together, and it doubles individual limits. If the group doesn't have limits yet, or you don't see that option, use the guidance below.

Base your first amounts on last month's actual spend, not an estimate. You need two numbers for the group. Adding or editing limits for a group can suggest these automatically. You can also verify them in **Analytics**:

- **Last month's spend for the group:** In **Analytics**, filter the members table to the group and add up the spend.

- **The group's top spender:** The first row when you sort that table by spend.

A good starting point is a pooled budget of about three times last month's group spend, and a member monthly limit of about three times the top spender's spend.

For example, if a group spent $1450 last month and its top spender used $310, set the pooled budget to $4350 and the member monthly limit to about $950. With these amounts, requests for more should be rare and the pooled budget should last the month.

## Set a pooled budget

Set the pooled budget and the member monthly limit together from the group's row in the spend limits table.

1. Navigate to **[Organization settings > Usage](https://claude.ai/admin-settings/usage)**.

2. Scroll to **Spend limits** and select the "By group/tier" tab.

3. Find the group, click the menu button to the right, and select "Edit limit and budget" (or "Edit pooled budget," if you see it).

4. Under **Monthly pooled budget**, enter an amount. If you see "Set amount," select it first: A suggested amount based on the group's recent usage is filled in, and you can change it.

  - If you see "Switch to a pooled budget" instead, click it, then click "Create pooled budget" and skip the remaining steps. This also doubles the group's individual limit and any custom limits set for specific members, up to the pooled budget. You'll see the group's new individual limit before you confirm, but not the new custom limits, so check those afterward.

5. Under **Individual limit** (the member monthly limit), enter an amount, or click "Add individual limit" first if you see it. If you see **Member monthly limit** instead, click "Use" to apply the suggested limit, or enter your own. If you don't want a member limit, select "No member limit" or click "Remove," whichever you see.

6. Click "Save."

If the limit for each member is too low for the pooled budget, you'll see either the lowest limit you can save or a warning with an option to raise it.

If the group doesn't have a spend limit yet, you can set a pooled budget when you add one. On the "By group/tier" tab, click the add button, select the group, set the amount under **Monthly pooled budget**, and click "Add pooled budget" or "Add spend limit," whichever you see. A monthly limit is optional.

## Change, freeze, or turn off a pooled budget

- **Change the amount:** Select "Edit limit and budget" (or "Edit pooled budget," if you see it) in the group's row menu and enter a new amount.

- **Freeze the group:** Set the pooled budget to $0, if the screen accepts it. Group members can no longer spend from this pooled budget.

- **Pause the pooled budget:** Select "Paused" if you see it. The amount is kept but not enforced until you select "Set amount" again. To remove the pool, select "No pooled budget," or "Remove budget" in the group's row menu, whichever you see. If you see neither, remove the group's spend limit.

- **Remove the group's spend limit:** This also removes the group's pooled budget.

## Set the budget priority for users in several groups

If a user belongs to more than one group with a pooled budget, the largest pooled budget pays first by default. When it is used up, the next largest with usage remaining pays. To choose the order yourself:

1. Navigate to **[Organization settings > Usage](https://claude.ai/admin-settings/usage)**.

2. In the **Pooled budget priority** row under **Spending defaults**, select "Custom order." This row appears when at least two groups have pooled budgets.

3. Use the arrows to put the groups in order, with the most specific team first.

4. Click "Save order."

With a custom order, the first pooled budget in your list with budget remaining pays.

![](https://downloads.intercomcdn.com/i/o/lupk8zyo/2719736736/a4ec8e92af4975a87891357e5dbd/6f58b496-432d-4069-ba18-72a6390ab2ea)

**Note:** Budget priority only decides the order in which pooled budgets pay. To choose which group's member monthly limit applies to a user in more than one group, use the **When members have more than one limit** setting (previously **Member limit from groups**) under **Spending defaults**.

## Monitor pooled budgets

Check pooled budget usage at any time in the **Pooled budget** column on the "By group/tier" tab in **[Organization settings > Usage](https://claude.ai/admin-settings/usage)**. The column shows each group's pooled budget and how much of it has been used this month. The bar turns amber at 75% and red at 90%. A dash means the group has no pooled budget.

When a pooled budget reaches 50%, 75%, 95%, and 100% of its monthly amount, everyone with the Billing permission gets an email, and a notice for the group appears at the top of Organization settings and on the Usage page. Click "View group" in the notice to go to the group's row, or "Raise budget" if you see it, then dismiss the notice once you've acted on it.

To tell whether your amounts are right, also check the number of requests under **Review requests**. If a pooled budget is 75% used before the 20th of the month, consider raising it by 50%. If users keep requesting more, raise the member monthly limit.

## What users see

Nothing changes for users until they reach their own monthly spend limit or until every pooled budget they can use is used up. At that point, a message appears in the message box with a "Request more" button. If the pooled budget is used up, the message says their team's shared budget has run out.

Requests from users appear under **Review requests**. Users never see the group's name or the pooled budget amount.

## Limitations

- The **Billing** permission applies across your whole organization, so anyone who can edit one group's pooled budget can edit every group's pooled budget.

- Pooled budgets can only be managed in **Organization settings**. They aren't available through the Admin API yet.