# Manage usage credits for Team and seat-based Enterprise plans

This article explains how Team and seat-based Enterprise plan Owners and Primary Owners can purchase usage credits, allowing members to continue using Claude, Claude Cowork, and Claude Code after reaching usage limits for their assigned seat.

## What are usage credits?

Usage credits allow Team and seat-based Enterprise plan members on Standard and Premium seats to continue working with Claude, Cowork, and Claude Code after reaching their included usage limits. Instead of being blocked upon hitting limits, members can keep working without interruption.

**Important:** Usage credits don't apply to current usage-based Enterprise plans. On those plans, there's no included usage allowance to run out of—all usage is billed at API rates from the first token. For details on how usage and spend limits work on usage-based plans, see **[How am I billed for my Enterprise plan?](https://support.claude.com/en/articles/11526368-how-am-i-billed-for-my-enterprise-plan)**

---

## How usage credits work

After an organization Owner or Primary Owner configures your account for usage credits, you'll start using them as soon as you reach your seat's usage limit. Your subsequent usage will be billed at standard API pricing rates as you continue working.

Some Team plans also have shared daily and weekly limits on the whole team's total usage. If your team reaches one, you'll continue on usage credits if they're turned on. Otherwise, you'll need to wait until the limit resets, even if you have usage left on your own limits.

**For Team plans:** Owners can pre-purchase usage credits that they can control using spend limits.

**For seat-based Enterprise plans:** Usage credits are billed at the end of each month based on your actual usage during the billing period.

---

## Enable usage credits

### For Team owners

1. Log in to your Team organization as an Owner or Primary Owner.

2. Navigate to **[Organization settings > Usage](https://claude.ai/admin-settings/usage)**.

3. Toggle on "Turn on usage credits."

4. You'll be prompted to pay for usage credits.

5. Next, you'll see the option to enable auto-reload; choose "Reload when balance reaches" and enter the amount to reload.

6. Set a monthly spend limit to apply organization-wide.

7. Enable usage credits for the entire organization, or for specific users where available.

**Note:** Spend limits for individual members aren't available to every Team organization. If usage credits are on and **Organization settings > Usage** shows **Spend by org member** instead of **Spend limits by user**, they aren't available for yours. Owners and Primary Owners can still set an organization-wide spend limit.

### For seat-based Enterprise owners

1. Log in to your seat-based Enterprise organization as an Owner or Primary Owner.

2. Navigate to **[Organization settings > Usage](https://claude.ai/admin-settings/usage)**.

3. Toggle on "Enable extra usage" (labeled "Turn on usage credits" on some plans).

4. You'll be prompted to set monthly spend limits for the organization as a whole, by seat tier, or for individual members.

### How can members switch to usage credits once they're enabled?

Once an organization owner has enabled usage credits:

1. Continue using Claude or Claude Code normally.

2. When you reach your usage limit and choose to continue working, your usage credit consumption will be tracked and billed according to your plan type.

---

## Organization-wide spend limits

Owners and Primary Owners of Team and seat-based Enterprise plans can set organization-wide spend limits to ensure predictable costs while providing flexibility for critical work.

**Note:** If you're on an Enterprise plan, you can also set spend limits at the group level. See **[Manage groups and group spend limits on Enterprise plans](https://support.claude.com/en/articles/13799932-manage-groups-and-group-spend-limits-on-enterprise-plans)**.

### Spend limits

After navigating to **[Organization settings > Usage](https://claude.ai/admin-settings/usage)** and enabling this feature, Owners can set a monthly spend limit on the entire organization's usage credits. Setting a limit here controls total usage credit spend across your whole organization, regardless of individual or seat limits.

The **Usage and spend limits** section will show the current limit (if any) or **Unlimited**. Clicking on "Adjust limit" opens a modal where you can either input an amount and click "Set spend limit," or click "Set to unlimited" to remove the organization-wide monthly spend limit.

Changes to your organization’s overall spend limit go into effect immediately.

### Seat spend limits for seat-based Enterprise plans

Owners and Primary Owners on **seat-based Enterprise plans only** can set spend limits that apply to all users within a specific seat tier.

Select the "By group" tab to see **Standard seats** and **Premium seats** groups. Click the "..." icon next to the current limit, then "Edit limit." This opens a modal where you can either select "Set dollar amount" and input an amount, or click "Unlimited" to remove the limit for that seat type. Click "Set limit" to save your changes.

If the **When members have more than one limit** setting (previously **Member limit from groups**) under **Spending defaults** is "Lowest limit," a seat spend limit isn't counted for members of a group with an active pooled budget above $0, unless that limit is $0. Those members can spend past the seat limit, up to any other limit that applies to them, such as the pooled budget.

---

## User-level spend limits

Owners and Primary Owners can also set individual monthly spend limits, where available, for each member by finding **Spend limits by user** and clicking the "..." button next to the user, then "Edit limit."

Enter the amount and click "Set limit." Alternatively, selecting "Unlimited" will remove that member's monthly spend limit. Any seat-level or group monthly limits no longer apply to them. Any organization-wide spend limit still applies, as do any pooled group budgets on Enterprise plans.

This allows owners fine control over usage credits, so you can set limits for different members based on their roles or individual needs. Once a user reaches their defined spend limit, this will automatically pause their usage credits until the end of the month. They will need to wait for their usage limits to reset before using Claude again.

Note that the **Spend limits by user** section has a **MTD Spend** column, so you can track members' usage patterns and optimize seat assignments.

**Note:** Spend limits for individual members aren't available to every Team organization. If usage credits are on and **Organization settings > Usage** shows **Spend by org member** instead of **Spend limits by user**, they aren't available for yours. Owners and Primary Owners can still set an organization-wide spend limit.

---

## Usage credit pricing

Usage credits are billed at standard API rates; see our **[pricing page](https://claude.com/pricing#api)** for details.

Price and plans are subject to change at Anthropic's discretion.

---

## Request usage credits for seat-based Enterprise plans

Members of seat-based Enterprise plans will see a "Request usage credits" link upon hitting their included usage limit.

Click this to send a request to organization Admins to either switch you to a Premium seat (if you're currently assigned to a Standard seat) or enable usage credits for your user account. This will change to **Request sent to admin** after clicking it, indicating that you submitted a request for a seat tier increase or usage credits to an organization Admin.

Owners, Primary Owners, and custom roles with the Billing permission set to "Can manage" can review these requests in **[Organization settings > Usage](https://claude.ai/admin-settings/usage)**. Clicking into "Review requests" will open a modal where each requester is listed, along with their current seat, and the time they asked for more usage. Click "Increase limit" next to each request you want to approve. Owners and Primary Owners will also receive emails about new requests.

### Disable usage credit requests

If you want to prevent users from submitting requests for usage credits, an organization owner can follow these steps:

1. Navigate to **[Organization settings > Usage](https://claude.ai/admin-settings/usage)**.

2. Scroll to the bottom of the page and find **Usage credit requests**.

3. Toggle it off.

---

## Frequently asked questions

### Do usage credits expire or get refunded?

Usage credits purchased for Team and seat-based Enterprise plans expire 12 months after purchase, and purchases are non-refundable. See the **[Supplemental Credit Terms](https://www.anthropic.com/legal/credit-terms)** for details. If your organization moves from Team to Enterprise, any unused balance carries over. Learn more about **[migrating your organization from Team to Enterprise](https://support.claude.com/en/articles/13779868)**.

### What happens when I reach my spend limit?

If your account is configured for usage credits and you exceed your set spend limit, your usage credits are paused until the end of the month, or until your limits are adjusted. You can keep using what your seat includes. If you reach your seat's usage limits, you can use Claude, Cowork, and Claude Code again once they reset.

### Why was I able to exceed my spend limit?

It's possible to slightly exceed your defined spend limit. Our system checks if you're within your limit before you're allowed to make a single request or send a message. Once the request is processed, we calculate your token consumption, which means you may bypass your limit with that request. Once this happens, any subsequent requests will be blocked.

### Can usage credits be disabled completely?

Yes, Owners and Primary Owners can choose to disable usage credits for members, which means that members of the organization will be unable to continue working once they reach their usage limits and will need to wait for them to reset. Turning off usage credits doesn't stop services billed to your organization, such as Code Review and Claude Tag. To stop a service's charges, set its spend limit to $0 in the Services section of **[Organization settings > Usage](https://claude.ai/admin-settings/usage)**.