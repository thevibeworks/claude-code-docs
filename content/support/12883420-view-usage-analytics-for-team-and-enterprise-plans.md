# View usage analytics for Team and Enterprise plans

This article explains how to view and export usage analytics for your organization.

Usage analytics are available to Team plan Owners and Primary Owners, and Enterprise plan Owners, Primary Owners, and Admins. Enterprise Admins can view all analytics except Spend.

Usage analytics help you track team activity, feature adoption, and spend directly from your admin dashboard. You can monitor how your organization uses Claude and export detailed reports for your own analysis.

Primary Owners and Owners can access analytics via dedicated Analytics settings by clicking your initials in the lower left corner and selecting **[Analytics](https://claude.ai/analytics/overview)** from the menu. Additionally, the Chat, Claude Code, Claude Design, and Cowork options offer product-specific analytics, and the Surveys option lets you ask users directly about their experience.

---

## Overview

This page includes the following analytics:

### Summary

- Weekly active members

- PRs created in Code

- Sessions in Cowork

![](https://downloads.intercomcdn.com/i/o/lupk8zyo/2515895966/9f231a620f47d49e0ee648152189/848c1787-4eaa-4809-8fd2-1dbe2722560f)

### Who’s using Claude?

- Active members and assigned seats

- Groups

- Members

Use the dropdown on the **Active members and assigned seats** chart to filter by product, including Claude Design.

![](https://downloads.intercomcdn.com/i/o/lupk8zyo/2515896351/4d955858e6662c37489cc1470871/457cf159-8c2a-4403-ba22-cb92cb47e459)

### How are they using Claude?

- Adoption level

- Product stickiness

- Skills (including cost per use and number of uses)

- Connectors (including the number of users, plus counts of read and write actions)

- How agentic is their work? (beta)

![](https://downloads.intercomcdn.com/i/o/lupk8zyo/2583875713/e3cb3c329f3b643cb9a3809876b3/image.png)

![](https://downloads.intercomcdn.com/i/o/lupk8zyo/2515896563/abf008596ce5501297a609696362/fce5423c-4769-4b73-9a0a-c50f6407ebea)

### What are the results?

- PRs created

- Designs created

- File operations

- Conversations

- MCP writes

- Estimated time saved

![](https://downloads.intercomcdn.com/i/o/lupk8zyo/2515896943/dd415f03afe56ca38308ef987f86/189e8ebc-5594-4f4b-bd84-e3c11c824d5b)

### How much is Claude costing?

**Note:** If you're on a **[seat-based Enterprise plan](https://support.claude.com/en/articles/13393991-purchase-and-manage-seats-on-enterprise-plans#h_6a78e30e26)**, spend reports only appear if your organization has **[enabled usage credits](https://support.claude.com/en/articles/12005970-)**. The spend data covers overage spend only—usage within seat-based allotments isn't included.

This section includes the following analytics:

- Usage limits

- Spend concentration

- Total spend (month-to-date, quarter-to-date, year-to-date, 1 year)—the graph shows your actual spend and list price

- Spend by model (month-to-date, quarter-to-date, year-to-date, 1 year)

![](https://downloads.intercomcdn.com/i/o/lupk8zyo/2515896942/b403f2d216fc40b5195911020b8e/446b99f1-3187-4b79-b2be-9f17b1632ff8)

![](https://downloads.intercomcdn.com/i/o/lupk8zyo/2515896941/2239ce38639df339b24d5af1cb50/f829bc2a-ee52-4135-9b13-09ef1b7d66d6)

**Note:** For a view of how spend limits are affecting your organization, you can also check the **Blocked by a spend limit** section at the top of **[Organization settings > Usage](https://claude.ai/admin-settings/usage)**. **Blocked by a spend limit** is built for usage-based Enterprise plans. Orgs without usage-based seats only see how many members are blocked or near their limit right now. Learn more about **[monitoring usage and spend on Enterprise plans](https://support.claude.com/en/articles/11526368-how-am-i-billed-for-my-enterprise-plan#h_ae17ec8236)**.

## Export a spend report

You can export a detailed spend report as a CSV file. The report provides per-user, per-model visibility into token usage and estimated spend within a selected time period, updated daily.

To export spend data:

1. Navigate to **[Settings > Analytics](https://claude.ai/analytics/activity)**.

2. Scroll down to the **How much is Claude costing?** section.

3. Click the "Export spend report" button.

4. Select a time period: MTD, Last Month, Last 90 Days, or Custom.

5. If you select "Custom," choose your start and end dates. You can go back up to 90 days, and the most recent data available is from yesterday.

6. Click "Download."

### What's included in the report?

Each row in the CSV represents a specific person's usage of a specific model, with spend summed across the entire date range selected for the export. The report includes the following fields:

- User's email

- Account UUID

- Product (such as Chat, Claude Code, Cowork, or Office Agents)

  - Office Agents aggregates usage from the Claude add-ins for Excel, PowerPoint, and Word.

- Model and model family

- Request count (`total_requests`)

  - The count of individual API calls made to Claude. Each time an app or user sends a message and gets a response, that counts as a request.

- Prompt tokens (`total_prompt_tokens`)

  - The number of tokens consumed by the input side of each request. This includes system prompts, conversation history, user messages, tool definitions, etc.

- Completion tokens (`total_completion_tokens`)

  - The number of tokens generated by Claude when it responds*,* including extended thinking tokens.

- Net spend (`total_net_spend_usd`)

  - Your usage charges (in USD) after any discounts or negotiated rates, but before any credits are applied.

- Gross spend (`total_gross_spend_usd`)

  - Your cost (in USD) before any discounts or credits.

Analytics chat, the Analytics API, and exported spend reports from the analytics dashboard should closely match your invoice. Spend grouped by project tag may not match. The cost and usage endpoints of the Analytics API export include both discounted price and list price.

**Note:** Some activity previously grouped under Claude Code, including Code Review and security features, now appears as separate line items.

**Important:** Spend data refreshes daily and has a one-day delay. For usage-based Enterprise plans, the export captures your organization's full usage. For seat-based Enterprise plans with usage credits enabled, **the export only reflects spend that exceeds your seat allotment.**

---

## Claude Chat

Navigate to **[Analytics > Claude Chat](https://claude.ai/analytics/usage)** to view usage and activity metrics for your organization. This page includes the following analytics:

### Chats

- Chats per day

- Percentage of users with 1 or more chat

- Total number of chats (1 week, 1 month, 3 months, 1 year)

- Top members by chats

**Note:** These metrics cover classic projects only. Activity in the new version counts toward the product it bills to, without a per-project breakdown in the dashboard.

![](https://downloads.intercomcdn.com/i/o/lupk8zyo/2515898793/405db0c492da11886c28a2b82731/71a55afc-1cef-4c50-b7e1-86775cb9a168)

### Projects

- Projects created per day

- Percentage of users with 1 or more project

- Projects listed with the number of users, conversations, and messages associated with each one.

- Top members by project usage

![](https://downloads.intercomcdn.com/i/o/lupk8zyo/2515899610/91d93108f0767e795fb9e488e882/71607d6d-dff1-4a13-a445-aa1d79850eed)

### Artifacts

- Artifacts created per day

- Percentage of users with 1 or more artifact

- Top 10 users by artifacts generated (month-to-date, quarter-to-date, year-to-date, 1 year)

For views and reuses of artifacts on Explore, owners can see **Explore usage** in **Organization settings > Artifacts**.

![](https://downloads.intercomcdn.com/i/o/lupk8zyo/2515899838/33d737f2357d6e485704669962ae/43faadc3-47da-4a93-bbb7-47a7983e7441)

---

## Claude Code

Navigate to **[Analytics > Claude Code](https://claude.ai/analytics/claude-code)** to view usage and value metrics for Claude Code across your organization. The page has three tabs.

### Productivity

- PRs with Claude Code

- LOC with Claude Code

- Adoption

- Total PRs per user

- Pull requests / lines of code

- Suggestion accept rate

- Lines of code accepted

- Leaderboard (Pull requests / lines of code) with an option to export users

### Usage

- Users with skills

- Known MCP servers

- Top skills

- Top MCP servers

- Tool usage

- Feature adoption

- Sessions by agent type

Usage data refreshes daily.

### Value

- Estimated productivity lift

- Time recovered (annual)

- Cost per commit

- Cost per PR

- Cost per session

- Top spenders

- Spend concentration

- Automation leverage

- Observed metrics

- Calibrations

Every formula on the Value tab is shown inline, and you can adjust the inputs to match your organization's assumptions.

For contribution metrics, GitHub setup, and per-developer detail, refer to[**Claude Code usage analytics**](https://support.claude.com/en/articles/12157520-claude-code-usage-analytics).

---

## Claude Design

Navigate to **[Analytics > Claude Design](https://claude.ai/analytics/claude-design)** to view usage and activity metrics for Claude Design across your organization. This page includes:

- Daily, weekly, and monthly active users

- An active users chart showing daily and weekly trends (1 week, 1 month, 3 months, 1 year)

Data is shown in UTC and refreshes daily.

**Note:** Claude Design must be enabled for your organization. On Enterprise plans with the Analytics API enabled, Claude Design analytics are also available in the **[Analytics API](https://platform.claude.com/docs/en/manage-claude/analytics-api#get-access-to-the-claude-enterprise-analytics-api)**. These analytics cover only the standalone version, which closed on December 14, 2026. They don't include designs made in conversations or the **Artifacts** tab.

---

## Cowork

Navigate to **[Analytics > Cowork](https://claude.ai/analytics/cowork)** to view usage and activity metrics for Claude Cowork across your organization. This page includes:

- Cowork sessions per day

- Percentage of users with one or more Cowork sessions

- Daily, weekly, and monthly active Cowork users

![](https://downloads.intercomcdn.com/i/o/lupk8zyo/2515901489/8005693d55b7fefbfe9233258d39/106c22a0-3f47-47a6-abbd-4788dd70f218)

**Note:** Cowork analytics are available alongside Chat and Claude Code data in the **[Analytics API](https://platform.claude.com/docs/en/manage-claude/analytics-api)**.

---

## Surveys

Navigate to **[Analytics > Surveys](https://claude.ai/analytics/surveys)** to ask users short, in-product questions about what they're getting out of Claude and review the aggregated answers. Surveys appear to users as a small card in Cowork or chat, and results include response rates, a breakdown by surface and group, and a CSV export per survey. Learn more about **[creating surveys for your organization](https://support.claude.com/en/articles/16764057)**.

---

## View your own usage as a member

If you’re on a usage-based seat on an Enterprise plan, you can go to **[Settings > Usage](https://claude.ai/settings/usage)** in Claude on the web or Claude Desktop to see your own usage. This page shows only your own usage.

Your organization's admins may also see your usage in analytics and spend reports. Seeing your usage doesn’t change your limits, plan, or billing.

**Settings > Usage** shows:

- Your spend this month, any monthly spend limit set for you, and when it resets

- An hourly view of when you used Claude this week and, if you also used Claude last week, how the two weeks compare

- Your share of requests by product and by model this month

- Your skills ranked by estimated spend

- Your daily spend by product

- The devices signed in to your account (you can sign out of other browsers and apps listed there)

Spend this month and daily spend show your usage as it counts toward your spend limit. They aren’t billed amounts and can differ from your organization’s invoice.

**Note:** Recent usage can take a few hours to appear in the hourly view. The "Spend by skill" section shows the current month through yesterday, and its costs are estimates, not what your organization is billed. Spend by skill and daily spend appear only for organizations on usage-based billing. If your organization has turned off **Member analytics**, you won’t see the hourly view or the breakdowns.

**Note:** This view is for usage-based seats. Seat-based users and users in organizations with FERPA or HIPAA protections see a different **Settings > Usage** page.

---

## Turn individual usage analytics on or off

**Note:** The **Member analytics** toggle is available to Enterprise organizations on usage-based billing. It doesn’t appear for Team plan organizations or for seat-based Enterprise organizations.

Owners, Primary Owners, and custom roles with the Billing permission set to "Can manage" can use the Member analytics toggle to control whether members see the hourly view and usage breakdowns in **Settings > Usage**. The setting applies to the whole organization.

To turn individual usage analytics on or off:

1. Navigate to **[Organization settings > Usage](https://claude.ai/admin-settings/usage)**.

2. Find the **Member analytics** toggle.

3. Switch it on or off.

When it’s off, users no longer see the hourly view, the comparison with last week, their daily spend, or which products, models, and skills they use. They still see their spend this month, any spend limits, and their signed-in devices.

**Note:** **Member analytics** has been on by default since July 11, 2026. To keep users from seeing these breakdowns, turn the setting off.

---

## Access your analytics data programmatically

If you’re on an Enterprise plan and want to pull analytics data into your own dashboards or reporting tools, the Analytics API gives you programmatic access to the same usage and engagement metrics available in the analytics dashboard. To get started, refer to our **[Analytics API docs](https://platform.claude.com/docs/en/manage-claude/analytics-api)**.

**Important**: Only your organization's Primary Owner can enable the Analytics API and create Analytics API keys, from **[Organization settings > API](https://claude.ai/admin-settings/api-access)**: under **APIs**, turn on Analytics API; under **Keys**, click "+Create key" and select the `read:analytics` scope. Owners and Admins don't see the Analytics API on that page at all. That's expected, not a permissions error—ask your Primary Owner to enable it and create the key.